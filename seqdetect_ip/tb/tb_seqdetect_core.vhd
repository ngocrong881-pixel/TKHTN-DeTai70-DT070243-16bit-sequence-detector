-- Testbench tu kiem tra cho seqdetect_core (5 kich ban, 7 phep do)

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;

entity tb_seqdetect_core is
end entity tb_seqdetect_core;

architecture sim of tb_seqdetect_core is

    constant CLK_PERIOD : time := 10 ns;

    signal aclk         : std_logic := '0';
    signal aresetn      : std_logic := '0';
    signal i_ctrl       : std_logic_vector(31 downto 0) := (others => '0');
    signal i_cfg        : std_logic_vector(31 downto 0) := (others => '0');
    signal i_stream     : std_logic_vector(31 downto 0) := (others => '0');

    signal o_status     : std_logic_vector(31 downto 0);
    signal o_match_cnt  : std_logic_vector(31 downto 0);
    signal o_window_dbg : std_logic_vector(31 downto 0);
    signal o_match_led  : std_logic;

    signal dbg_fsm_state     : std_logic_vector(2 downto 0);
    signal dbg_busy          : std_logic;
    signal dbg_match_found   : std_logic;
    signal dbg_valid_bit_cnt : std_logic_vector(4 downto 0);
    signal dbg_rem_bits      : std_logic_vector(5 downto 0);
    signal dbg_curr_window   : std_logic_vector(15 downto 0);
    signal dbg_last_match    : std_logic_vector(15 downto 0);

    signal sim_done : boolean := false;

    constant BIT_ENABLE        : std_logic_vector(31 downto 0) := x"00000001";
    constant BIT_SOFT_CLEAR    : std_logic_vector(31 downto 0) := x"00000002";
    constant BIT_OVERLAP_EN    : std_logic_vector(31 downto 0) := x"00000004";
    constant BIT_STOP_ON_MATCH : std_logic_vector(31 downto 0) := x"00000008";
    constant BIT_START_STREAM  : std_logic_vector(31 downto 0) := x"00000010";
    constant BIT_CLR_MATCH     : std_logic_vector(31 downto 0) := x"00000020";

    function slv16_to_hex(val : std_logic_vector(15 downto 0)) return string is
        constant HEX_CHARS : string(1 to 16) := "0123456789ABCDEF";
        variable res       : string(1 to 4);
        variable nib       : std_logic_vector(3 downto 0);
    begin
        for i in 0 to 3 loop
            nib := val(15 - i * 4 downto 12 - i * 4);
            if (nib = "0000") or (nib = "0001") or (nib = "0010") or (nib = "0011") or
               (nib = "0100") or (nib = "0101") or (nib = "0110") or (nib = "0111") or
               (nib = "1000") or (nib = "1001") or (nib = "1010") or (nib = "1011") or
               (nib = "1100") or (nib = "1101") or (nib = "1110") or (nib = "1111") then
                res(i + 1) := HEX_CHARS(to_integer(unsigned(nib)) + 1);
            else
                res(i + 1) := 'X';
            end if;
        end loop;
        return res;
    end function;

begin

    dbg_fsm_state     <= o_status(2 downto 0);
    dbg_busy          <= o_status(3);
    dbg_match_found   <= o_status(4);
    dbg_valid_bit_cnt <= o_status(12 downto 8);
    dbg_rem_bits      <= o_status(21 downto 16);
    dbg_curr_window   <= o_window_dbg(15 downto 0);
    dbg_last_match    <= o_window_dbg(31 downto 16);

    u_dut : entity work.seqdetect_core
        port map (
            aclk         => aclk,
            aresetn      => aresetn,
            i_ctrl       => i_ctrl,
            i_cfg        => i_cfg,
            i_stream     => i_stream,
            o_status     => o_status,
            o_match_cnt  => o_match_cnt,
            o_window_dbg => o_window_dbg,
            o_match_led  => o_match_led
        );

    clk_proc : process
    begin
        while not sim_done loop
            aclk <= '0';
            wait for CLK_PERIOD / 2;
            aclk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process clk_proc;

    -- Tien trinh kiem thu chinh
    stim_proc : process
        variable pass_cnt   : integer := 0;
        variable fail_cnt   : integer := 0;
        variable test1_bits : std_logic_vector(6 downto 0);
        variable single_bit : std_logic_vector(31 downto 0);
        variable l          : line;

        procedure print_msg(constant msg : in string) is
            variable ln : line;
        begin
            write(ln, msg);
            writeline(output, ln);
        end procedure;

        procedure soft_clear_ip(
            constant overlap    : in std_logic;
            constant stop_match : in std_logic
        ) is
            variable base_mode : std_logic_vector(31 downto 0);
        begin
            base_mode := BIT_ENABLE;
            if overlap = '1' then
                base_mode := base_mode or BIT_OVERLAP_EN;
            end if;
            if stop_match = '1' then
                base_mode := base_mode or BIT_STOP_ON_MATCH;
            end if;

            wait until rising_edge(aclk);
            i_ctrl <= base_mode or BIT_SOFT_CLEAR;
            wait until rising_edge(aclk);
            i_ctrl <= base_mode;
            wait until rising_edge(aclk);
            wait for 1 ns;
        end procedure;

        procedure config_pattern(
            constant pattern : in std_logic_vector(15 downto 0);
            constant pat_len : in natural
        ) is
        begin
            wait until rising_edge(aclk);
            i_cfg <= "00000000000" & std_logic_vector(to_unsigned(pat_len, 5)) & pattern;
            wait until rising_edge(aclk);
            wait for 1 ns;
        end procedure;

        procedure push_stream(
            constant data       : in std_logic_vector(31 downto 0);
            constant len        : in natural;
            constant overlap    : in std_logic;
            constant stop_match : in std_logic
        ) is
            variable base_mode : std_logic_vector(31 downto 0);
            variable timeout   : integer;
        begin
            base_mode := BIT_ENABLE or
                         std_logic_vector(shift_left(to_unsigned(len, 32), 8));
            if overlap = '1' then
                base_mode := base_mode or BIT_OVERLAP_EN;
            end if;
            if stop_match = '1' then
                base_mode := base_mode or BIT_STOP_ON_MATCH;
            end if;

            wait until rising_edge(aclk);
            i_stream <= data;
            i_ctrl   <= base_mode or BIT_START_STREAM;

            wait until rising_edge(aclk);
            i_ctrl   <= base_mode;

            wait for 1 ns;
            timeout := 0;
            while (dbg_busy = '1') and (timeout < 200) loop
                wait until rising_edge(aclk);
                wait for 1 ns;
                timeout := timeout + 1;
            end loop;

            wait until rising_edge(aclk);
            wait for 1 ns;
        end procedure;

        procedure check_result(
            constant test_name : in string;
            constant exp_cnt   : in natural;
            constant exp_led   : in std_logic;
            constant exp_state : in natural
        ) is
            variable got_cnt   : integer;
            variable got_state : integer;
            variable exp_led_i : integer;
            variable got_led_i : integer;
            variable ln        : line;
        begin
            got_cnt   := to_integer(unsigned(o_match_cnt));
            got_state := to_integer(unsigned(dbg_fsm_state));
            if exp_led = '1' then exp_led_i := 1; else exp_led_i := 0; end if;
            if o_match_led = '1' then got_led_i := 1; else got_led_i := 0; end if;

            if (got_cnt = exp_cnt) and (o_match_led = exp_led) and (got_state = exp_state) then
                write(ln, string'("[PASS] "));
                write(ln, test_name);
                write(ln, string'(" | match_cnt="));
                write(ln, got_cnt);
                write(ln, string'(", led="));
                write(ln, got_led_i);
                write(ln, string'(", fsm_state="));
                write(ln, got_state);
                write(ln, string'(", win=0x"));
                write(ln, slv16_to_hex(dbg_curr_window));
                writeline(output, ln);
                pass_cnt := pass_cnt + 1;
            else
                write(ln, string'("[FAIL] "));
                write(ln, test_name);
                write(ln, string'(" | GOT(cnt="));
                write(ln, got_cnt);
                write(ln, string'(", led="));
                write(ln, got_led_i);
                write(ln, string'(", state="));
                write(ln, got_state);
                write(ln, string'(") != EXP(cnt="));
                write(ln, exp_cnt);
                write(ln, string'(", led="));
                write(ln, exp_led_i);
                write(ln, string'(", state="));
                write(ln, exp_state);
                write(ln, string'(")"));
                writeline(output, ln);
                fail_cnt := fail_cnt + 1;
            end if;
        end procedure;

    begin
        aresetn  <= '0';
        i_ctrl   <= (others => '0');
        i_cfg    <= (others => '0');
        i_stream <= (others => '0');

        for i in 1 to 5 loop
            wait until rising_edge(aclk);
        end loop;
        aresetn <= '1';
        for i in 1 to 2 loop
            wait until rising_edge(aclk);
        end loop;

        print_msg("==================================================================");
        print_msg(" BAT DAU MO PHONG KIEM THU SEQDETECT_CORE - VHDL (DE 70)          ");
        print_msg("==================================================================");

        -- TEST 1: 4-bit 1011, single-bit, Overlap
        config_pattern("0000000000001011", 4);
        soft_clear_ip('1', '0');
        test1_bits := "1011011";
        for idx in 6 downto 0 loop
            single_bit    := (others => '0');
            single_bit(0) := test1_bits(idx);
            push_stream(single_bit, 1, '1', '0');
        end loop;
        check_result("TEST 1 (4-bit 1011, single-bit push, Overlap=1)", 2, '1', 1);

        -- TEST 2: 5-bit 10101, frame 9-bit, Overlap
        config_pattern("0000000000010101", 5);
        soft_clear_ip('1', '0');
        push_stream(x"00000" & "000" & "101010101", 9, '1', '0');
        check_result("TEST 2 (5-bit 10101, stream 101010101, Overlap=1)", 3, '1', 1);

        -- TEST 3: 5-bit 10101, Non-Overlap
        config_pattern("0000000000010101", 5);
        soft_clear_ip('0', '0');
        push_stream(x"00000" & "000" & "101010101", 9, '0', '0');
        check_result("TEST 3A (5-bit 10101, stream 101010101, Non-Overlap=0)", 1, '1', 1);

        push_stream(x"00000001", 1, '0', '0');
        push_stream(x"00000" & "0000000" & "10101", 5, '0', '0');
        check_result("TEST 3B (Non-Overlap tiep tuc nap them chuoi moi)", 2, '1', 1);

        -- TEST 4: 16-bit 0xA5C3
        config_pattern(x"A5C3", 16);
        soft_clear_ip('1', '0');
        push_stream(x"A5C3A5C3", 32, '1', '0');
        check_result("TEST 4 (Max 16-bit 0xA5C3 in 32-bit frame 0xA5C3A5C3)", 2, '1', 1);

        -- TEST 5: Stop-on-Match (ST_HALT & unlock)
        config_pattern("0000000000001101", 4);
        soft_clear_ip('0', '1');
        push_stream(x"00000" & "001101110100", 12, '0', '1');
        check_result("TEST 5A (Stop-on-match locks FSM in ST_HALT=4 at cnt=1)", 1, '1', 4);

        wait until rising_edge(aclk);
        i_ctrl <= BIT_ENABLE or BIT_STOP_ON_MATCH or BIT_CLR_MATCH;
        wait until rising_edge(aclk);
        i_ctrl <= BIT_ENABLE or BIT_STOP_ON_MATCH;
        wait until rising_edge(aclk);
        wait until rising_edge(aclk);
        wait for 1 ns;
        check_result("TEST 5B (Clear match flag unlocks ST_HALT -> ST_RUN_WAIT=1)", 1, '0', 1);

        print_msg("==================================================================");
        write(l, string'(" KET QUA TONG KET: PASS = "));
        write(l, pass_cnt);
        write(l, string'(" | FAIL = "));
        write(l, fail_cnt);
        writeline(output, l);
        print_msg("==================================================================");

        wait for 50 ns;
        sim_done <= true;
        wait;
    end process stim_proc;

end architecture sim;
