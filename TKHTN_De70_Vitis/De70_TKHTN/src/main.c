/* De tai 70 - seqdetect_ip (MicroBlaze / Arty A7, Vitis Unified 2024.1) */

#include "xparameters.h"
#include "xil_io.h"
#include "xil_types.h"
#include "xil_printf.h"

/* Dia chi co so seqdetect_ip (SDT) */
#if defined(XPAR_SEQDETECT_IP_0_BASEADDR)
    #define SEQDETECT_BASEADDR      XPAR_SEQDETECT_IP_0_BASEADDR
#elif defined(XPAR_SEQDETECT_IP_0_S00_AXI_BASEADDR)
    #define SEQDETECT_BASEADDR      XPAR_SEQDETECT_IP_0_S00_AXI_BASEADDR
#elif defined(XPAR_SEQDETECT_IP_BASEADDR)
    #define SEQDETECT_BASEADDR      XPAR_SEQDETECT_IP_BASEADDR
#else
    #define SEQDETECT_BASEADDR      0x44A00000U
#endif

/* Ban do thanh ghi AXI4-Lite */
#define REG_CTRL_OFFSET             0x00U
#define REG_CFG_OFFSET              0x04U
#define REG_STREAM_IN_OFFSET        0x08U
#define REG_STATUS_OFFSET           0x0CU
#define REG_MATCH_CNT_OFFSET        0x10U
#define REG_WINDOW_DBG_OFFSET       0x14U

#define CTRL_ENABLE                 (1U << 0)
#define CTRL_SOFT_CLEAR             (1U << 1)
#define CTRL_OVERLAP_EN             (1U << 2)
#define CTRL_STOP_ON_MATCH          (1U << 3)
#define CTRL_START_STREAM           (1U << 4)
#define CTRL_CLR_MATCH              (1U << 5)
#define CTRL_STREAM_LEN_SHIFT       8U

#define FSM_ST_IDLE                 0U
#define FSM_ST_RUN_WAIT             1U
#define FSM_ST_SHIFT_EVAL           2U
#define FSM_ST_MATCH                3U
#define FSM_ST_HALT                 4U

typedef struct {
    u16 pattern;
    u8  pat_len;
    u8  overlap_en;
    u8  stop_on_match;
} SeqDetectConfig;

static SeqDetectConfig g_cfg = {
    0x0015U,
    5U,
    1U,
    0U
};

/* Giao tiep thanh ghi AXI4-Lite */
static inline void seq_write_reg(u32 offset, u32 val)
{
    Xil_Out32(SEQDETECT_BASEADDR + offset, val);
}

static inline u32 seq_read_reg(u32 offset)
{
    return Xil_In32(SEQDETECT_BASEADDR + offset);
}

static u32 seq_build_base_ctrl(const SeqDetectConfig *cfg, u8 stream_len)
{
    u32 ctrl = CTRL_ENABLE;
    if (cfg->overlap_en != 0U) {
        ctrl |= CTRL_OVERLAP_EN;
    }
    if (cfg->stop_on_match != 0U) {
        ctrl |= CTRL_STOP_ON_MATCH;
    }
    ctrl |= (((u32)stream_len & 0x3FU) << CTRL_STREAM_LEN_SHIFT);
    return ctrl;
}

static void seq_apply_config(const SeqDetectConfig *cfg)
{
    u32 cfg_word = (((u32)cfg->pat_len & 0x1FU) << 16) | ((u32)cfg->pattern & 0xFFFFU);
    seq_write_reg(REG_CFG_OFFSET, cfg_word);
    seq_write_reg(REG_CTRL_OFFSET, seq_build_base_ctrl(cfg, 0U));
}

static void seq_soft_clear(const SeqDetectConfig *cfg)
{
    u32 base = seq_build_base_ctrl(cfg, 0U);
    seq_write_reg(REG_CTRL_OFFSET, base);
    seq_write_reg(REG_CTRL_OFFSET, base | CTRL_SOFT_CLEAR);
    seq_write_reg(REG_CTRL_OFFSET, base);
}

static void seq_clear_match_flag(const SeqDetectConfig *cfg)
{
    u32 base = seq_build_base_ctrl(cfg, 0U);
    seq_write_reg(REG_CTRL_OFFSET, base);
    seq_write_reg(REG_CTRL_OFFSET, base | CTRL_CLR_MATCH);
    seq_write_reg(REG_CTRL_OFFSET, base);
}

static void seq_push_frame(const SeqDetectConfig *cfg, u32 frame_data, u8 frame_len)
{
    u32 base;
    u32 timeout = 10000U;

    if ((frame_len == 0U) || (frame_len > 32U)) {
        return;
    }

    base = seq_build_base_ctrl(cfg, frame_len);
    seq_write_reg(REG_STREAM_IN_OFFSET, frame_data);

    seq_write_reg(REG_CTRL_OFFSET, base);
    seq_write_reg(REG_CTRL_OFFSET, base | CTRL_START_STREAM);
    seq_write_reg(REG_CTRL_OFFSET, base);

    while (((seq_read_reg(REG_STATUS_OFFSET) >> 3) & 0x1U) != 0U) {
        if (--timeout == 0U) {
            break;
        }
    }
}

/* Hien thi va nhap lieu UART */
static const char *seq_fsm_name(u32 state)
{
    switch (state & 0x7U) {
        case FSM_ST_IDLE:       return "ST_IDLE";
        case FSM_ST_RUN_WAIT:   return "ST_RUN_WAIT";
        case FSM_ST_SHIFT_EVAL: return "ST_SHIFT_EVAL";
        case FSM_ST_MATCH:      return "ST_MATCH";
        case FSM_ST_HALT:       return "ST_HALT";
        default:                return "ST_UNKNOWN";
    }
}

static void print_bin16(u16 val, u8 nbits)
{
    int i;
    if (nbits == 0U) {
        return;
    }
    if (nbits > 16U) {
        nbits = 16U;
    }
    for (i = (int)nbits - 1; i >= 0; i--) {
        outbyte(((val >> i) & 1U) ? '1' : '0');
    }
}

static void seq_print_status(const SeqDetectConfig *cfg)
{
    u32 status    = seq_read_reg(REG_STATUS_OFFSET);
    u32 match_cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    u32 win_dbg   = seq_read_reg(REG_WINDOW_DBG_OFFSET);

    u32 fsm_state = status & 0x7U;
    u32 busy      = (status >> 3) & 0x1U;
    u32 matched   = (status >> 4) & 0x1U;
    u32 valid_cnt = (status >> 8) & 0x1FU;
    u16 curr_win  = (u16)(win_dbg & 0xFFFFU);
    u16 last_win  = (u16)((win_dbg >> 16) & 0xFFFFU);

    xil_printf("  -> FSM: %s (%lu) | Busy: %lu | ValidBits: %lu/%u\r\n",
               seq_fsm_name(fsm_state),
               (unsigned long)fsm_state,
               (unsigned long)busy,
               (unsigned long)valid_cnt,
               (unsigned int)cfg->pat_len);

    xil_printf("  -> MatchFound (LED LD4): %s | MatchCnt: %lu\r\n",
               matched ? "ON (1)" : "OFF (0)",
               (unsigned long)match_cnt);

    xil_printf("  -> Cua so 16-bit hien tai: ");
    print_bin16(curr_win, 16U);
    xil_printf(" (0x%04X) | LastMatch: 0x%04X\r\n",
               (unsigned int)curr_win, (unsigned int)last_win);
}

static char uart_read_choice(void)
{
    char c;
    while (1) {
        c = inbyte();
        if ((c != '\r') && (c != '\n') && (c != ' ') && (c != '\t')) {
            xil_printf("\r\n");
            return c;
        }
    }
}

static int uart_read_binary_str(char *buf, int max_bits)
{
    int len = 0;
    char c;

    while (1) {
        c = inbyte();

        if ((c == '\r') || (c == '\n')) {
            if (len == 0) {
                continue;
            }
            buf[len] = '\0';
            xil_printf("\r\n");
            return len;
        }

        if ((c == '\b') || (c == 0x7F)) {
            if (len > 0) {
                len--;
                outbyte('\b');
                outbyte(' ');
                outbyte('\b');
            }
            continue;
        }

        if ((c == 0x1B) || (c == 'q') || (c == 'Q')) {
            xil_printf("\r\n");
            return -1;
        }

        if ((c == '0') || (c == '1')) {
            if (len < max_bits) {
                buf[len++] = c;
            }
        }
    }
}

/* Self-Test tu dong (5 kich ban) */
static void seq_run_selftest(void)
{
    SeqDetectConfig tc;
    u32 pass = 0U;
    u32 fail = 0U;
    u32 status, cnt;
    int i;
    const u8 t1_stream[7] = {1U, 0U, 1U, 1U, 0U, 1U, 1U};

    xil_printf("\r\n======================================================================\r\n");
    xil_printf(" CHAY BO SELF-TEST TU DONG TREN PHAN CUNG SEQDETECT_IP (5 KICH BAN)\r\n");
    xil_printf("======================================================================\r\n");

    seq_write_reg(REG_CFG_OFFSET, 0x0004000BU);
    if (seq_read_reg(REG_CFG_OFFSET) != 0x0004000BU) {
        xil_printf("[LOI] Khong doc/ghi duoc thanh ghi CFG tai BaseAddr 0x%08lX!\r\n",
                   (unsigned long)SEQDETECT_BASEADDR);
        xil_printf("      Hay kiem tra lai SEQDETECT_BASEADDR trong xparameters.h.\r\n");
        return;
    }

    /* Test 1: 4-bit 1011, Overlap */
    tc.pattern = 0x000BU;
    tc.pat_len = 4U;
    tc.overlap_en = 1U;
    tc.stop_on_match = 0U;
    seq_apply_config(&tc);
    seq_soft_clear(&tc);
    for (i = 0; i < 7; i++) {
        seq_push_frame(&tc, (u32)t1_stream[i], 1U);
    }
    cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    status = seq_read_reg(REG_STATUS_OFFSET);
    if ((cnt == 2U) && (((status >> 4) & 1U) == 1U)) {
        xil_printf("[PASS] Test 1: 4-bit '1011' nap tung bit le (Overlap=1)     -> MatchCnt = %lu\r\n", (unsigned long)cnt);
        pass++;
    } else {
        xil_printf("[FAIL] Test 1: Ky vong 2, nhan duoc MatchCnt = %lu\r\n", (unsigned long)cnt);
        fail++;
    }

    /* Test 2: 5-bit 10101, Overlap */
    tc.pattern = 0x0015U;
    tc.pat_len = 5U;
    tc.overlap_en = 1U;
    tc.stop_on_match = 0U;
    seq_apply_config(&tc);
    seq_soft_clear(&tc);
    seq_push_frame(&tc, 0x00000155U, 9U);
    cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    if (cnt == 3U) {
        xil_printf("[PASS] Test 2: 5-bit '10101' khung '101010101' (Overlap=1)  -> MatchCnt = %lu\r\n", (unsigned long)cnt);
        pass++;
    } else {
        xil_printf("[FAIL] Test 2: Ky vong 3, nhan duoc MatchCnt = %lu\r\n", (unsigned long)cnt);
        fail++;
    }

    /* Test 3: 5-bit 10101, Non-Overlap */
    tc.overlap_en = 0U;
    seq_apply_config(&tc);
    seq_soft_clear(&tc);
    seq_push_frame(&tc, 0x00000155U, 9U);
    cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    if (cnt == 1U) {
        xil_printf("[PASS] Test 3: 5-bit '10101' khung '101010101' (Overlap=0)  -> MatchCnt = %lu\r\n", (unsigned long)cnt);
        pass++;
    } else {
        xil_printf("[FAIL] Test 3: Ky vong 1, nhan duoc MatchCnt = %lu\r\n", (unsigned long)cnt);
        fail++;
    }

    /* Test 4: 16-bit 0xA5C3 */
    tc.pattern = 0xA5C3U;
    tc.pat_len = 16U;
    tc.overlap_en = 1U;
    tc.stop_on_match = 0U;
    seq_apply_config(&tc);
    seq_soft_clear(&tc);
    seq_push_frame(&tc, 0xA5C3A5C3U, 32U);
    cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    if (cnt == 2U) {
        xil_printf("[PASS] Test 4: Toi da 16-bit 0xA5C3 trong khung 0xA5C3A5C3  -> MatchCnt = %lu\r\n", (unsigned long)cnt);
        pass++;
    } else {
        xil_printf("[FAIL] Test 4: Ky vong 2, nhan duoc MatchCnt = %lu\r\n", (unsigned long)cnt);
        fail++;
    }

    /* Test 5: Stop-on-Match (ST_HALT) */
    tc.pattern = 0x000DU;
    tc.pat_len = 4U;
    tc.overlap_en = 0U;
    tc.stop_on_match = 1U;
    seq_apply_config(&tc);
    seq_soft_clear(&tc);
    seq_push_frame(&tc, 0x00000374U, 12U);
    cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    status = seq_read_reg(REG_STATUS_OFFSET);
    if ((cnt == 1U) && ((status & 0x7U) == FSM_ST_HALT)) {
        seq_clear_match_flag(&tc);
        status = seq_read_reg(REG_STATUS_OFFSET);
        if (((status & 0x7U) == FSM_ST_RUN_WAIT) && (((status >> 4) & 1U) == 0U)) {
            xil_printf("[PASS] Test 5: Stop-on-Match khoa ST_HALT & mo khoa thanh cong -> MatchCnt = %lu\r\n", (unsigned long)cnt);
            pass++;
        } else {
            xil_printf("[FAIL] Test 5: Loi mo khoa ST_HALT (status=0x%08lX)\r\n", (unsigned long)status);
            fail++;
        }
    } else {
        xil_printf("[FAIL] Test 5: FSM khong khoa tai ST_HALT (cnt=%lu, state=%lu)\r\n",
                   (unsigned long)cnt, (unsigned long)(status & 0x7U));
        fail++;
    }

    xil_printf("----------------------------------------------------------------------\r\n");
    xil_printf(" KET QUA SELF-TEST: PASS = %lu/5 | FAIL = %lu/5\r\n",
               (unsigned long)pass, (unsigned long)fail);
    xil_printf("======================================================================\r\n");

    seq_apply_config(&g_cfg);
    seq_soft_clear(&g_cfg);
}

/* Menu tuong tac UART */
static void menu_set_pattern(void)
{
    char buf[20];
    int len, i;
    u16 pat = 0U;

    xil_printf("\r\n[1] Nhap chuoi mau nhi phan (1..16 bit, VD: 1011, 10101) roi nhan Enter\r\n");
    xil_printf("    (Nhan 'q' de huy): ");
    len = uart_read_binary_str(buf, 16);
    if (len <= 0) {
        xil_printf("  -> Da huy thay doi chuoi mau.\r\n");
        return;
    }

    for (i = 0; i < len; i++) {
        pat = (u16)((pat << 1) | ((buf[i] == '1') ? 1U : 0U));
    }

    g_cfg.pattern = pat;
    g_cfg.pat_len = (u8)len;
    seq_apply_config(&g_cfg);
    seq_soft_clear(&g_cfg);

    xil_printf("  -> Da cap nhat chuoi mau: ");
    print_bin16(g_cfg.pattern, g_cfg.pat_len);
    xil_printf(" (%u bit, 0x%04X) va xoa mem bo dem.\r\n",
               (unsigned int)g_cfg.pat_len, (unsigned int)g_cfg.pattern);
}

static void menu_set_mode(void)
{
    char c;
    xil_printf("\r\n[2] Chon che do phat hien:\r\n");
    xil_printf("    1. OVERLAP     + Dem lien tuc (Continuous)\r\n");
    xil_printf("    2. NON-OVERLAP + Dem lien tuc (Continuous)\r\n");
    xil_printf("    3. OVERLAP     + Dung khi khop (Stop-on-Match -> ST_HALT)\r\n");
    xil_printf("    4. NON-OVERLAP + Dung khi khop (Stop-on-Match -> ST_HALT)\r\n");
    xil_printf("    Chon (1-4): ");
    c = uart_read_choice();

    switch (c) {
        case '1': g_cfg.overlap_en = 1U; g_cfg.stop_on_match = 0U; break;
        case '2': g_cfg.overlap_en = 0U; g_cfg.stop_on_match = 0U; break;
        case '3': g_cfg.overlap_en = 1U; g_cfg.stop_on_match = 1U; break;
        case '4': g_cfg.overlap_en = 0U; g_cfg.stop_on_match = 1U; break;
        default:
            xil_printf("  -> Lua chon khong hop le, giu nguyen che do cu.\r\n");
            return;
    }

    seq_apply_config(&g_cfg);
    seq_soft_clear(&g_cfg);
    xil_printf("  -> Da ap dung che do moi va Reset bo dem!\r\n");
}

static void menu_single_bit_stepper(void)
{
    char c;
    u32 prev_cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);

    xil_printf("\r\n[3] CHE DO NAP TUNG BIT TRUC TIEP (Go phim '0' hoac '1', go 'q' de thoat):\r\n");
    xil_printf("    Chuoi mau dang tim: ");
    print_bin16(g_cfg.pattern, g_cfg.pat_len);
    xil_printf(" (%u bit)\r\n", (unsigned int)g_cfg.pat_len);

    while (1) {
        c = inbyte();
        if ((c == 'q') || (c == 'Q') || (c == 0x1B)) {
            xil_printf("\r\n  -> Thoat che do nap tung bit.\r\n");
            break;
        }
        if ((c == '0') || (c == '1')) {
            u32 status, new_cnt;
            u16 win16;

            seq_push_frame(&g_cfg, (c == '1') ? 1U : 0U, 1U);
            status  = seq_read_reg(REG_STATUS_OFFSET);
            new_cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
            win16   = (u16)(seq_read_reg(REG_WINDOW_DBG_OFFSET) & 0xFFFFU);

            xil_printf("  Bit '%c' -> Win[%u:0]=", c, (unsigned int)(g_cfg.pat_len - 1U));
            print_bin16(win16, g_cfg.pat_len);
            xil_printf(" (valid %lu/%u) | FSM=%s | Cnt=%lu | LED=%lu",
                       (unsigned long)((status >> 8) & 0x1FU),
                       (unsigned int)g_cfg.pat_len,
                       seq_fsm_name(status & 0x7U),
                       (unsigned long)new_cnt,
                       (unsigned long)((status >> 4) & 0x1U));

            if (new_cnt > prev_cnt) {
                xil_printf("  <== KHOP CHUOI!");
                prev_cnt = new_cnt;
            }
            xil_printf("\r\n");
        }
    }
}

static void menu_push_long_stream(void)
{
    char buf[132];
    int total_len, offset;
    u32 before_cnt, after_cnt;

    xil_printf("\r\n[4] Nhap dong bit kiem tra (1..128 bit, VD: 101010101) roi nhan Enter\r\n");
    xil_printf("    (Nhan 'q' de huy): ");
    total_len = uart_read_binary_str(buf, 128);
    if (total_len <= 0) {
        xil_printf("  -> Da huy nap dong bit.\r\n");
        return;
    }

    before_cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);

    offset = 0;
    while (offset < total_len) {
        int chunk = total_len - offset;
        u32 frame = 0U;
        int i;

        if (chunk > 32) {
            chunk = 32;
        }
        for (i = 0; i < chunk; i++) {
            frame = (frame << 1) | ((buf[offset + i] == '1') ? 1U : 0U);
        }

        seq_push_frame(&g_cfg, frame, (u8)chunk);
        offset += chunk;

        if ((seq_read_reg(REG_STATUS_OFFSET) & 0x7U) == FSM_ST_HALT) {
            break;
        }
    }

    after_cnt = seq_read_reg(REG_MATCH_CNT_OFFSET);
    xil_printf("  -> Da dich xong %d bit! Phat hien them: %lu lan (Tong MatchCnt = %lu)\r\n",
               total_len,
               (unsigned long)(after_cnt - before_cnt),
               (unsigned long)after_cnt);
    seq_print_status(&g_cfg);
}

static void print_main_menu(void)
{
    xil_printf("\r\n================ MENU DIEU KHIEN SEQDETECT_IP (DE 70) ================\r\n");
    xil_printf(" BaseAddr : 0x%08lX | Pattern : ", (unsigned long)SEQDETECT_BASEADDR);
    print_bin16(g_cfg.pattern, g_cfg.pat_len);
    xil_printf(" (%u bit, 0x%04X)\r\n", (unsigned int)g_cfg.pat_len, (unsigned int)g_cfg.pattern);
    xil_printf(" Che do   : %s | %s\r\n",
               g_cfg.overlap_en ? "OVERLAP (Chong lap)" : "NON-OVERLAP (Khong chong lap)",
               g_cfg.stop_on_match ? "STOP-ON-MATCH (Khoa ST_HALT)" : "CONTINUOUS (Dem lien tuc)");
    seq_print_status(&g_cfg);
    xil_printf("----------------------------------------------------------------------\r\n");
    xil_printf(" [1] Cau hinh chuoi mau can tim (1..16 bit)\r\n");
    xil_printf(" [2] Chon che do (Overlap / Non-Overlap & Stop-on-Match)\r\n");
    xil_printf(" [3] Nap tung bit le truc tiep ('0'/'1') & xem FSM chuyen trang thai\r\n");
    xil_printf(" [4] Nap mot dong bit dai (1..128 bit) de phat hien & dem so lan khop\r\n");
    xil_printf(" [5] Soft Clear (Xoa cua so, Reset MatchCnt = 0 & tat LED LD4)\r\n");
    xil_printf(" [6] Xoa rieng co MatchFound / Mo khoa ST_HALT (giu nguyen MatchCnt)\r\n");
    xil_printf(" [7] Chay lai bo Self-Test tu dong (5 kich ban chuan)\r\n");
    xil_printf("======================================================================\r\n");
    xil_printf("Chon chuc nang (1-7): ");
}

int main(void)
{
    char choice;

    xil_printf("\r\n\r\n");
    xil_printf("**********************************************************************\r\n");
    xil_printf("*  HE THONG MICROBLAZE + SEQDETECT_IP (DE 70 - DIEU KHIEN & FSM)     *\r\n");
    xil_printf("*  Kit: Digilent Arty A7 | Vivado & Vitis Unified IDE 2024.1         *\r\n");
    xil_printf("**********************************************************************\r\n");

    seq_run_selftest();

    while (1) {
        print_main_menu();
        choice = uart_read_choice();

        switch (choice) {
            case '1':
                menu_set_pattern();
                break;

            case '2':
                menu_set_mode();
                break;

            case '3':
                menu_single_bit_stepper();
                break;

            case '4':
                menu_push_long_stream();
                break;

            case '5':
                seq_soft_clear(&g_cfg);
                xil_printf("  -> Da thuc hien Soft Clear (MatchCnt = 0, LED LD4 = OFF).\r\n");
                break;

            case '6':
                seq_clear_match_flag(&g_cfg);
                xil_printf("  -> Da xoa co MatchFound (LED LD4 = OFF) va mo khoa ST_HALT.\r\n");
                break;

            case '7':
                seq_run_selftest();
                break;

            default:
                xil_printf("  -> Vui long chon tu 1 den 7!\r\n");
                break;
        }
    }

    return 0;
}