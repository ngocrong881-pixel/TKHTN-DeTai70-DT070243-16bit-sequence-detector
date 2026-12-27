----------------------------------------------------------------------------------
-- De tai 70 - Nhom Dieu khien va May trang thai
-- Entity: seqdetect_core (VHDL)
-- Chuc nang: Phat hien chuoi bit cau hinh duoc (1..16 bit) trong dong du lieu vao
-- Kien truc: Tach bach Control Unit (FSM 5 trang thai) + Datapath
-- Chuan VHDL: IEEE 1076-1993 / 2008 tuong thich 100% voi Vivado 2024.1
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity seqdetect_core is
    port (
        aclk         : in  std_logic;                     -- Clock he thong (100 MHz)
        aresetn      : in  std_logic;                     -- Synchronous Reset tich cuc thap (Active-Low)

        -- Thanh ghi dieu khien & cau hinh tu giao tiep AXI4-Lite (Read/Write)
        i_ctrl       : in  std_logic_vector(31 downto 0); -- 0x00 - CTRL
        i_cfg        : in  std_logic_vector(31 downto 0); -- 0x04 - CFG
        i_stream     : in  std_logic_vector(31 downto 0); -- 0x08 - STREAM_IN

        -- Thanh ghi trang thai & ket qua tra ve AXI4-Lite (Read-Only)
        o_status     : out std_logic_vector(31 downto 0); -- 0x0C - STATUS
        o_match_cnt  : out std_logic_vector(31 downto 0); -- 0x10 - MATCH_CNT
        o_window_dbg : out std_logic_vector(31 downto 0); -- 0x14 - WINDOW_DBG

        -- Ngo ra phan cung noi truc tiep ra LED tren kit Digilent Arty A7
        o_match_led  : out std_logic
    );
end entity seqdetect_core;

architecture rtl of seqdetect_core is

    -- =========================================================================
    -- KHAI BAO TIN HIEU PHAN 1: GIAI MA THANH GHI & EDGE DETECTOR
    -- =========================================================================
    signal ctrl_enable        : std_logic;
    signal ctrl_soft_clear    : std_logic;
    signal ctrl_overlap_en    : std_logic;
    signal ctrl_stop_on_match : std_logic;
    signal ctrl_start_stream  : std_logic;
    signal ctrl_clr_match     : std_logic;
    signal raw_stream_len     : unsigned(5 downto 0);

    signal cfg_pattern        : std_logic_vector(15 downto 0);
    signal raw_pat_len        : unsigned(4 downto 0);

    signal eff_pat_len        : unsigned(4 downto 0);
    signal eff_stream_len     : unsigned(5 downto 0);
    signal cfg_valid          : std_logic;
    signal stream_len_ok      : std_logic;

    signal prev_soft_clear    : std_logic := '0';
    signal prev_start_stream  : std_logic := '0';
    signal prev_clr_match     : std_logic := '0';

    signal pulse_soft_clear   : std_logic;
    signal pulse_start_stream : std_logic;
    signal pulse_clr_match    : std_logic;

    -- =========================================================================
    -- KHAI BAO TIN HIEU PHAN 2: CONTROL UNIT - MAY TRANG THAI HUU HAN (FSM)
    -- =========================================================================
    type fsm_state_t is (
        ST_IDLE,        -- 000: Trang thai nghi (enable = 0)
        ST_RUN_WAIT,    -- 001: San sang cho nap bit/khung bit moi
        ST_SHIFT_EVAL,  -- 010: Dang dich tung bit va so khop mau
        ST_MATCH,       -- 011: Phat hien chuoi khop
        ST_HALT         -- 100: Dung khoa sau khi khop (stop_on_match = 1)
    );

    signal curr_state     : fsm_state_t := ST_IDLE;
    signal next_state     : fsm_state_t;
    signal fsm_state_code : std_logic_vector(2 downto 0);

    signal dp_load_stream : std_logic;
    signal dp_shift_en    : std_logic;
    signal fsm_busy       : std_logic;

    -- =========================================================================
    -- KHAI BAO TIN HIEU PHAN 3: DATAPATH
    -- =========================================================================
    signal stream_buf        : std_logic_vector(31 downto 0) := (others => '0');
    signal tx_idx            : unsigned(4 downto 0)          := (others => '0');
    signal rem_bits          : unsigned(5 downto 0)          := (others => '0');
    signal window_reg        : std_logic_vector(15 downto 0) := (others => '0');
    signal last_match_win    : std_logic_vector(15 downto 0) := (others => '0');
    signal valid_bit_cnt     : unsigned(4 downto 0)          := (others => '0');
    signal match_cnt         : unsigned(31 downto 0)         := (others => '0');
    signal match_found       : std_logic                     := '0';

    signal mask_wide         : unsigned(16 downto 0);
    signal pat_mask          : std_logic_vector(15 downto 0);
    signal cur_bit           : std_logic;
    signal next_window       : std_logic_vector(15 downto 0);
    signal clamped_valid_cnt : unsigned(4 downto 0);
    signal next_valid_cnt    : unsigned(4 downto 0);
    signal is_match_now      : std_logic;

begin

    -- =========================================================================
    -- PHAN 1: GIAI MA THANH GHI & PHAT HIEN SUON LEN (0 -> 1)
    -- =========================================================================
    ctrl_enable        <= i_ctrl(0);
    ctrl_soft_clear    <= i_ctrl(1);
    ctrl_overlap_en    <= i_ctrl(2);
    ctrl_stop_on_match <= i_ctrl(3);
    ctrl_start_stream  <= i_ctrl(4);
    ctrl_clr_match     <= i_ctrl(5);
    raw_stream_len     <= unsigned(i_ctrl(13 downto 8));

    cfg_pattern        <= i_cfg(15 downto 0);
    raw_pat_len        <= unsigned(i_cfg(20 downto 16));

    -- Gioi han gia tri an toan cho pat_len (0..16) va stream_len (0..32)
    eff_pat_len    <= to_unsigned(16, 5) when (raw_pat_len > 16)    else raw_pat_len;
    eff_stream_len <= to_unsigned(32, 6) when (raw_stream_len > 32) else raw_stream_len;
    cfg_valid      <= '1' when (eff_pat_len /= 0)    else '0';
    stream_len_ok  <= '1' when (eff_stream_len /= 0) else '0';

    -- Luu trang thai truoc cua cac bit lenh de bat suon len
    edge_det_proc : process(aclk)
    begin
        if rising_edge(aclk) then
            if aresetn = '0' then
                prev_soft_clear   <= '0';
                prev_start_stream <= '0';
                prev_clr_match    <= '0';
            else
                prev_soft_clear   <= ctrl_soft_clear;
                prev_start_stream <= ctrl_start_stream;
                prev_clr_match    <= ctrl_clr_match;
            end if;
        end if;
    end process edge_det_proc;

    pulse_soft_clear   <= ctrl_soft_clear   and (not prev_soft_clear);
    pulse_start_stream <= ctrl_start_stream and (not prev_start_stream);
    pulse_clr_match    <= ctrl_clr_match    and (not prev_clr_match);

    -- =========================================================================
    -- PHAN 2: CONTROL UNIT - MAY TRANG THAI HUU HAN (FSM)
    -- =========================================================================
    -- Thanh ghi trang thai FSM (Synchronous Reset Active-Low)
    fsm_reg_proc : process(aclk)
    begin
        if rising_edge(aclk) then
            if aresetn = '0' then
                curr_state <= ST_IDLE;
            else
                curr_state <= next_state;
            end if;
        end if;
    end process fsm_reg_proc;

    -- Mach to hop chuyen trang thai FSM
    fsm_comb_proc : process(curr_state, ctrl_enable, pulse_soft_clear,
                            pulse_start_stream, cfg_valid, stream_len_ok,
                            is_match_now, rem_bits, ctrl_stop_on_match, pulse_clr_match)
    begin
        next_state <= curr_state;

        if ctrl_enable = '0' then
            next_state <= ST_IDLE;
        elsif pulse_soft_clear = '1' then
            next_state <= ST_RUN_WAIT;
        else
            case curr_state is
                when ST_IDLE =>
                    if (pulse_start_stream = '1') and (cfg_valid = '1') and (stream_len_ok = '1') then
                        next_state <= ST_SHIFT_EVAL;
                    else
                        next_state <= ST_RUN_WAIT;
                    end if;

                when ST_RUN_WAIT =>
                    if (pulse_start_stream = '1') and (cfg_valid = '1') and (stream_len_ok = '1') then
                        next_state <= ST_SHIFT_EVAL;
                    else
                        next_state <= ST_RUN_WAIT;
                    end if;

                when ST_SHIFT_EVAL =>
                    if is_match_now = '1' then
                        next_state <= ST_MATCH;
                    elsif rem_bits <= 1 then
                        next_state <= ST_RUN_WAIT;
                    else
                        next_state <= ST_SHIFT_EVAL;
                    end if;

                when ST_MATCH =>
                    if ctrl_stop_on_match = '1' then
                        next_state <= ST_HALT;
                    elsif rem_bits > 0 then
                        next_state <= ST_SHIFT_EVAL;
                    else
                        next_state <= ST_RUN_WAIT;
                    end if;

                when ST_HALT =>
                    if (pulse_clr_match = '1') or (ctrl_stop_on_match = '0') then
                        next_state <= ST_RUN_WAIT;
                    else
                        next_state <= ST_HALT;
                    end if;

                when others =>
                    next_state <= ST_IDLE;
            end case;
        end if;
    end process fsm_comb_proc;

    -- Tin hieu dieu khien xuat tu Control Unit sang Datapath
    dp_load_stream <= '1' when (ctrl_enable = '1') and (pulse_soft_clear = '0') and
                               ((curr_state = ST_IDLE) or (curr_state = ST_RUN_WAIT)) and
                               (pulse_start_stream = '1') and (cfg_valid = '1') and (stream_len_ok = '1')
                          else '0';

    dp_shift_en    <= '1' when (ctrl_enable = '1') and (pulse_soft_clear = '0') and
                               (curr_state = ST_SHIFT_EVAL)
                          else '0';

    fsm_busy       <= '1' when (curr_state = ST_SHIFT_EVAL) or (curr_state = ST_MATCH)
                          else '0';

    -- Ma hoa trang thai FSM ra 3-bit cho thanh ghi STATUS
    with curr_state select
        fsm_state_code <= "000" when ST_IDLE,
                          "001" when ST_RUN_WAIT,
                          "010" when ST_SHIFT_EVAL,
                          "011" when ST_MATCH,
                          "100" when ST_HALT,
                          "000" when others;

    -- =========================================================================
    -- PHAN 3: DATAPATH - DUONG DU LIEU DICH BIT, MAT NA DONG & SO KHOP
    -- =========================================================================
    -- Tao mat na dong 16-bit theo eff_pat_len (1..16): vi du 5 -> x"001F", 16 -> x"FFFF"
    mask_wide <= shift_left(to_unsigned(1, 17), to_integer(eff_pat_len)) - to_unsigned(1, 17);
    pat_mask  <= std_logic_vector(mask_wide(15 downto 0));

    -- Trich bit hien tai tu stream_buf (MSB xuong LSB) va du doan cua so ke tiep
    cur_bit           <= stream_buf(to_integer(tx_idx));
    next_window       <= window_reg(14 downto 0) & cur_bit;
    clamped_valid_cnt <= eff_pat_len when (valid_bit_cnt > eff_pat_len) else valid_bit_cnt;
    next_valid_cnt    <= (clamped_valid_cnt + 1) when (clamped_valid_cnt < eff_pat_len) else eff_pat_len;

    -- Mach so sanh chuoi bit voi mat na do dai cau hinh
    is_match_now <= '1' when (cfg_valid = '1') and
                             (next_valid_cnt = eff_pat_len) and
                             (((next_window xor cfg_pattern) and pat_mask) = x"0000")
                        else '0';

    -- Cap nhat cac thanh ghi Datapath
    datapath_proc : process(aclk)
    begin
        if rising_edge(aclk) then
            if aresetn = '0' then
                stream_buf     <= (others => '0');
                tx_idx         <= (others => '0');
                rem_bits       <= (others => '0');
                window_reg     <= (others => '0');
                last_match_win <= (others => '0');
                valid_bit_cnt  <= (others => '0');
                match_cnt      <= (others => '0');
                match_found    <= '0';
            elsif pulse_soft_clear = '1' then
                -- Xoa mem toan bo du lieu lam viec va bo dem
                stream_buf     <= (others => '0');
                tx_idx         <= (others => '0');
                rem_bits       <= (others => '0');
                window_reg     <= (others => '0');
                last_match_win <= (others => '0');
                valid_bit_cnt  <= (others => '0');
                match_cnt      <= (others => '0');
                match_found    <= '0';
            elsif ctrl_enable = '0' then
                -- Khi tat enable: dung khung dang dich nhung bao toan ket qua de CPU doc
                rem_bits       <= (others => '0');
            else
                -- Xoa rieng co match_found khi co xung clr_match_flag
                if pulse_clr_match = '1' then
                    match_found <= '0';
                end if;

                if (curr_state = ST_MATCH) and (ctrl_stop_on_match = '1') then
                    -- Khi vao ST_HALT thi huy phan bit con du trong khung hien tai
                    rem_bits <= (others => '0');
                elsif dp_load_stream = '1' then
                    -- Nap khung bit moi vao bo dem dich (eff_stream_len >= 1 tai day)
                    stream_buf <= i_stream;
                    tx_idx     <= resize(eff_stream_len - 1, 5);
                    rem_bits   <= eff_stream_len;
                elsif dp_shift_en = '1' then
                    -- Dich 1 bit vao cua so 16-bit va cap nhat con tro
                    window_reg <= next_window;
                    rem_bits   <= rem_bits - 1;
                    if tx_idx > 0 then
                        tx_idx <= tx_idx - 1;
                    else
                        tx_idx <= (others => '0');
                    end if;

                    if is_match_now = '1' then
                        match_found    <= '1';
                        match_cnt      <= match_cnt + 1;
                        last_match_win <= next_window and pat_mask;
                        -- Overlap = 1: giu nguyen cua so hop le; Non-overlap = 0: dem lai tu 0
                        if ctrl_overlap_en = '1' then
                            valid_bit_cnt <= eff_pat_len;
                        else
                            valid_bit_cnt <= (others => '0');
                        end if;
                    else
                        valid_bit_cnt <= next_valid_cnt;
                    end if;
                end if;
            end if;
        end if;
    end process datapath_proc;

    -- =========================================================================
    -- PHAN 4: DONG GOI THANH GHI NGO RA & TIN HIEU LED
    -- =========================================================================
    o_status     <= "0000000000" &
                    std_logic_vector(rem_bits) &
                    "000" &
                    std_logic_vector(valid_bit_cnt) &
                    "000" &
                    match_found &
                    fsm_busy &
                    fsm_state_code;

    o_match_cnt  <= std_logic_vector(match_cnt);
    o_window_dbg <= last_match_win & window_reg;
    o_match_led  <= match_found;

end architecture rtl;
