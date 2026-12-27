----------------------------------------------------------------------------------
-- De tai 70 - Nhom Dieu khien va May trang thai
-- File: seqdetect_ip_slave_lite_v1_0_S00_AXI.vhd
-- Chuc nang: Giao tiep AXI4-Lite Slave (6 thanh ghi 32-bit: 0x00..0x14)
--            ket noi voi loi phan cung seqdetect_core (VHDL)
-- Tuong thich: Vivado 2024.1 (su dung FSM doc/ghi state_write & state_read)
----------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity seqdetect_ip_slave_lite_v1_0_S00_AXI is
    generic (
        -- Users to add parameters here

        -- User parameters ends
        -- Do not modify the parameters beyond this line

        -- Width of S_AXI data bus
        C_S_AXI_DATA_WIDTH : integer := 32;
        -- Width of S_AXI address bus (6 thanh ghi -> 5 bit dia chi: 0x00..0x14)
        C_S_AXI_ADDR_WIDTH : integer := 5
    );
    port (
        -- Users to add ports here
        match_led     : out std_logic;
        -- User ports ends
        -- Do not modify the ports beyond this line

        -- Global Clock Signal
        S_AXI_ACLK    : in  std_logic;
        -- Global Reset Signal. This Signal is Active LOW
        S_AXI_ARESETN : in  std_logic;
        -- Write address (issued by master, acceped by Slave)
        S_AXI_AWADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        -- Write channel Protection type
        S_AXI_AWPROT  : in  std_logic_vector(2 downto 0);
        -- Write address valid
        S_AXI_AWVALID : in  std_logic;
        -- Write address ready
        S_AXI_AWREADY : out std_logic;
        -- Write data (issued by master, acceped by Slave)
        S_AXI_WDATA   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        -- Write strobes
        S_AXI_WSTRB   : in  std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
        -- Write valid
        S_AXI_WVALID  : in  std_logic;
        -- Write ready
        S_AXI_WREADY  : out std_logic;
        -- Write response
        S_AXI_BRESP   : out std_logic_vector(1 downto 0);
        -- Write response valid
        S_AXI_BVALID  : out std_logic;
        -- Response ready
        S_AXI_BREADY  : in  std_logic;
        -- Read address (issued by master, acceped by Slave)
        S_AXI_ARADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        -- Protection type
        S_AXI_ARPROT  : in  std_logic_vector(2 downto 0);
        -- Read address valid
        S_AXI_ARVALID : in  std_logic;
        -- Read address ready
        S_AXI_ARREADY : out std_logic;
        -- Read data (issued by slave)
        S_AXI_RDATA   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        -- Read response
        S_AXI_RRESP   : out std_logic_vector(1 downto 0);
        -- Read valid
        S_AXI_RVALID  : out std_logic;
        -- Read ready
        S_AXI_RREADY  : in  std_logic
    );
end seqdetect_ip_slave_lite_v1_0_S00_AXI;

architecture arch_imp of seqdetect_ip_slave_lite_v1_0_S00_AXI is

    -- Tin hieu noi bo giao tiep AXI4-Lite
    signal axi_awready : std_logic := '0';
    signal axi_wready  : std_logic := '0';
    signal axi_bresp   : std_logic_vector(1 downto 0) := "00";
    signal axi_bvalid  : std_logic := '0';
    signal axi_araddr  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal axi_arready : std_logic := '0';
    signal axi_rdata   : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
    signal axi_rresp   : std_logic_vector(1 downto 0) := "00";
    signal axi_rvalid  : std_logic := '0';

    -- ADDR_LSB = 2 cho bus 32-bit (bo qua 2 bit byte offset)
    -- OPT_MEM_ADDR_BITS = 2 -> giai ma 3 bit dia chi (4 downto 2) cho 6 thanh ghi
    constant ADDR_LSB          : integer := (C_S_AXI_DATA_WIDTH/32) + 1;
    constant OPT_MEM_ADDR_BITS : integer := 2;

    -- 3 Thanh ghi Ghi/Doc tu MicroBlaze (0x00, 0x04, 0x08)
    signal slv_reg0 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0'); -- 0x00: CTRL
    signal slv_reg1 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0'); -- 0x04: CFG
    signal slv_reg2 : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0'); -- 0x08: STREAM_IN

    -- 3 Bus Chi-Doc nhan tu loi seqdetect_core (0x0C, 0x10, 0x14)
    signal core_status     : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0); -- 0x0C: STATUS
    signal core_match_cnt  : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0); -- 0x10: MATCH_CNT
    signal core_window_dbg : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0); -- 0x14: WINDOW_DBG

    signal reg_data_out    : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);

    -- May trang thai Ghi (state_write) va Doc (state_read) chuan AXI4-Lite
    type write_state_t is (WR_IDLE, WR_EXEC, WR_RESP);
    type read_state_t  is (RD_IDLE, RD_EXEC, RD_DATA);

    signal state_write : write_state_t := WR_IDLE;
    signal state_read  : read_state_t  := RD_IDLE;

begin

    -- Gan tin hieu noi bo ra cac cong AXI4-Lite
    S_AXI_AWREADY <= axi_awready;
    S_AXI_WREADY  <= axi_wready;
    S_AXI_BRESP   <= axi_bresp;
    S_AXI_BVALID  <= axi_bvalid;
    S_AXI_ARREADY <= axi_arready;
    S_AXI_RDATA   <= axi_rdata;
    S_AXI_RRESP   <= axi_rresp;
    S_AXI_RVALID  <= axi_rvalid;

    -- =========================================================================
    -- MAY TRANG THAI GHI AXI4-LITE (state_write)
    -- =========================================================================
    axi_write_proc : process(S_AXI_ACLK)
        variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_awready <= '0';
                axi_wready  <= '0';
                axi_bvalid  <= '0';
                axi_bresp   <= "00";
                slv_reg0    <= (others => '0');
                slv_reg1    <= (others => '0');
                slv_reg2    <= (others => '0');
                state_write <= WR_IDLE;
            else
                case state_write is
                    when WR_IDLE =>
                        axi_bvalid <= '0';
                        if (S_AXI_AWVALID = '1') and (S_AXI_WVALID = '1') then
                            axi_awready <= '1';
                            axi_wready  <= '1';
                            state_write <= WR_EXEC;
                        else
                            axi_awready <= '0';
                            axi_wready  <= '0';
                        end if;

                    when WR_EXEC =>
                        -- Tai suon clock nay AWVALID & AWREADY = 1 va WVALID & WREADY = 1
                        axi_awready <= '0';
                        axi_wready  <= '0';

                        loc_addr := S_AXI_AWADDR(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
                        case loc_addr is
                            when "000" => -- 0x00: CTRL
                                for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8 - 1) loop
                                    if S_AXI_WSTRB(byte_index) = '1' then
                                        slv_reg0(byte_index*8 + 7 downto byte_index*8) <=
                                            S_AXI_WDATA(byte_index*8 + 7 downto byte_index*8);
                                    end if;
                                end loop;

                            when "001" => -- 0x04: CFG
                                for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8 - 1) loop
                                    if S_AXI_WSTRB(byte_index) = '1' then
                                        slv_reg1(byte_index*8 + 7 downto byte_index*8) <=
                                            S_AXI_WDATA(byte_index*8 + 7 downto byte_index*8);
                                    end if;
                                end loop;

                            when "010" => -- 0x08: STREAM_IN
                                for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8 - 1) loop
                                    if S_AXI_WSTRB(byte_index) = '1' then
                                        slv_reg2(byte_index*8 + 7 downto byte_index*8) <=
                                            S_AXI_WDATA(byte_index*8 + 7 downto byte_index*8);
                                    end if;
                                end loop;

                            when others =>
                                -- 0x0C, 0x10, 0x14 la thanh ghi Read-Only, bo qua thao tac ghi
                                null;
                        end case;

                        axi_bresp   <= "00"; -- OKAY
                        axi_bvalid  <= '1';
                        state_write <= WR_RESP;

                    when WR_RESP =>
                        if S_AXI_BREADY = '1' then
                            axi_bvalid  <= '0';
                            state_write <= WR_IDLE;
                        end if;

                    when others =>
                        state_write <= WR_IDLE;
                end case;
            end if;
        end if;
    end process axi_write_proc;

    -- =========================================================================
    -- MACH CHON KENH DU LIEU DOC (READ MULTIPLEXER: 0x00..0x14)
    -- =========================================================================
    read_mux_proc : process(axi_araddr, slv_reg0, slv_reg1, slv_reg2,
                            core_status, core_match_cnt, core_window_dbg)
        variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    begin
        loc_addr := axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
        case loc_addr is
            when "000"  => reg_data_out <= slv_reg0;        -- 0x00: CTRL (R/W)
            when "001"  => reg_data_out <= slv_reg1;        -- 0x04: CFG (R/W)
            when "010"  => reg_data_out <= slv_reg2;        -- 0x08: STREAM_IN (R/W)
            when "011"  => reg_data_out <= core_status;     -- 0x0C: STATUS (RO)
            when "100"  => reg_data_out <= core_match_cnt;  -- 0x10: MATCH_CNT (RO)
            when "101"  => reg_data_out <= core_window_dbg; -- 0x14: WINDOW_DBG (RO)
            when others => reg_data_out <= (others => '0');
        end case;
    end process read_mux_proc;

    -- =========================================================================
    -- MAY TRANG THAI DOC AXI4-LITE (state_read)
    -- =========================================================================
    axi_read_proc : process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_arready <= '0';
                axi_araddr  <= (others => '0');
                axi_rdata   <= (others => '0');
                axi_rresp   <= "00";
                axi_rvalid  <= '0';
                state_read  <= RD_IDLE;
            else
                case state_read is
                    when RD_IDLE =>
                        axi_rvalid <= '0';
                        if S_AXI_ARVALID = '1' then
                            axi_arready <= '1';
                            axi_araddr  <= S_AXI_ARADDR;
                            state_read  <= RD_EXEC;
                        else
                            axi_arready <= '0';
                        end if;

                    when RD_EXEC =>
                        -- Tai suon clock nay ARVALID & ARREADY = 1, axi_araddr da on dinh
                        axi_arready <= '0';
                        axi_rdata   <= reg_data_out;
                        axi_rresp   <= "00"; -- OKAY
                        axi_rvalid  <= '1';
                        state_read  <= RD_DATA;

                    when RD_DATA =>
                        if S_AXI_RREADY = '1' then
                            axi_rvalid <= '0';
                            state_read <= RD_IDLE;
                        end if;

                    when others =>
                        state_read <= RD_IDLE;
                end case;
            end if;
        end if;
    end process axi_read_proc;

    -- =========================================================================
    -- Add user logic here: Khoi tao loi phan cung seqdetect_core (De 70)
    -- =========================================================================
    u_seqdetect_core : entity work.seqdetect_core
        port map (
            aclk         => S_AXI_ACLK,
            aresetn      => S_AXI_ARESETN,
            i_ctrl       => slv_reg0,
            i_cfg        => slv_reg1,
            i_stream     => slv_reg2,
            o_status     => core_status,
            o_match_cnt  => core_match_cnt,
            o_window_dbg => core_window_dbg,
            o_match_led  => match_led
        );
    -- User logic ends

end arch_imp;