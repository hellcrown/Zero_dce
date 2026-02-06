-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
-- Tool Version Limit: 2024.11
-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- 
-- ==============================================================
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity zero_dce_accel_control_s_axi is
generic (
    C_S_AXI_ADDR_WIDTH    : INTEGER := 8;
    C_S_AXI_DATA_WIDTH    : INTEGER := 32);
port (
    ACLK                  :in   STD_LOGIC;
    ARESET                :in   STD_LOGIC;
    ACLK_EN               :in   STD_LOGIC;
    AWADDR                :in   STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
    AWVALID               :in   STD_LOGIC;
    AWREADY               :out  STD_LOGIC;
    WDATA                 :in   STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
    WSTRB                 :in   STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH/8-1 downto 0);
    WVALID                :in   STD_LOGIC;
    WREADY                :out  STD_LOGIC;
    BRESP                 :out  STD_LOGIC_VECTOR(1 downto 0);
    BVALID                :out  STD_LOGIC;
    BREADY                :in   STD_LOGIC;
    ARADDR                :in   STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
    ARVALID               :in   STD_LOGIC;
    ARREADY               :out  STD_LOGIC;
    RDATA                 :out  STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
    RRESP                 :out  STD_LOGIC_VECTOR(1 downto 0);
    RVALID                :out  STD_LOGIC;
    RREADY                :in   STD_LOGIC;
    in_img                :out  STD_LOGIC_VECTOR(63 downto 0);
    out_img               :out  STD_LOGIC_VECTOR(63 downto 0);
    lowres_ddr            :out  STD_LOGIC_VECTOR(63 downto 0);
    x1_store_ddr          :out  STD_LOGIC_VECTOR(63 downto 0);
    x2_store_ddr          :out  STD_LOGIC_VECTOR(63 downto 0);
    x3_store_ddr          :out  STD_LOGIC_VECTOR(63 downto 0);
    x4_store_ddr          :out  STD_LOGIC_VECTOR(63 downto 0);
    x5_store_ddr          :out  STD_LOGIC_VECTOR(63 downto 0);
    x6_store_ddr          :out  STD_LOGIC_VECTOR(63 downto 0);
    curve_buf_low_ddr     :out  STD_LOGIC_VECTOR(63 downto 0);
    curve_buf_high_ddr    :out  STD_LOGIC_VECTOR(63 downto 0);
    img_buf_ddr           :out  STD_LOGIC_VECTOR(63 downto 0);
    height                :out  STD_LOGIC_VECTOR(31 downto 0);
    width                 :out  STD_LOGIC_VECTOR(31 downto 0)
);
end entity zero_dce_accel_control_s_axi;

-- ------------------------Address Info-------------------
-- Protocol Used: ap_ctrl_none
--
-- 0x00 : reserved
-- 0x04 : reserved
-- 0x08 : reserved
-- 0x0c : reserved
-- 0x10 : Data signal of in_img
--        bit 31~0 - in_img[31:0] (Read/Write)
-- 0x14 : Data signal of in_img
--        bit 31~0 - in_img[63:32] (Read/Write)
-- 0x18 : reserved
-- 0x1c : Data signal of out_img
--        bit 31~0 - out_img[31:0] (Read/Write)
-- 0x20 : Data signal of out_img
--        bit 31~0 - out_img[63:32] (Read/Write)
-- 0x24 : reserved
-- 0x28 : Data signal of lowres_ddr
--        bit 31~0 - lowres_ddr[31:0] (Read/Write)
-- 0x2c : Data signal of lowres_ddr
--        bit 31~0 - lowres_ddr[63:32] (Read/Write)
-- 0x30 : reserved
-- 0x34 : Data signal of x1_store_ddr
--        bit 31~0 - x1_store_ddr[31:0] (Read/Write)
-- 0x38 : Data signal of x1_store_ddr
--        bit 31~0 - x1_store_ddr[63:32] (Read/Write)
-- 0x3c : reserved
-- 0x40 : Data signal of x2_store_ddr
--        bit 31~0 - x2_store_ddr[31:0] (Read/Write)
-- 0x44 : Data signal of x2_store_ddr
--        bit 31~0 - x2_store_ddr[63:32] (Read/Write)
-- 0x48 : reserved
-- 0x4c : Data signal of x3_store_ddr
--        bit 31~0 - x3_store_ddr[31:0] (Read/Write)
-- 0x50 : Data signal of x3_store_ddr
--        bit 31~0 - x3_store_ddr[63:32] (Read/Write)
-- 0x54 : reserved
-- 0x58 : Data signal of x4_store_ddr
--        bit 31~0 - x4_store_ddr[31:0] (Read/Write)
-- 0x5c : Data signal of x4_store_ddr
--        bit 31~0 - x4_store_ddr[63:32] (Read/Write)
-- 0x60 : reserved
-- 0x64 : Data signal of x5_store_ddr
--        bit 31~0 - x5_store_ddr[31:0] (Read/Write)
-- 0x68 : Data signal of x5_store_ddr
--        bit 31~0 - x5_store_ddr[63:32] (Read/Write)
-- 0x6c : reserved
-- 0x70 : Data signal of x6_store_ddr
--        bit 31~0 - x6_store_ddr[31:0] (Read/Write)
-- 0x74 : Data signal of x6_store_ddr
--        bit 31~0 - x6_store_ddr[63:32] (Read/Write)
-- 0x78 : reserved
-- 0x7c : Data signal of curve_buf_low_ddr
--        bit 31~0 - curve_buf_low_ddr[31:0] (Read/Write)
-- 0x80 : Data signal of curve_buf_low_ddr
--        bit 31~0 - curve_buf_low_ddr[63:32] (Read/Write)
-- 0x84 : reserved
-- 0x88 : Data signal of curve_buf_high_ddr
--        bit 31~0 - curve_buf_high_ddr[31:0] (Read/Write)
-- 0x8c : Data signal of curve_buf_high_ddr
--        bit 31~0 - curve_buf_high_ddr[63:32] (Read/Write)
-- 0x90 : reserved
-- 0x94 : Data signal of img_buf_ddr
--        bit 31~0 - img_buf_ddr[31:0] (Read/Write)
-- 0x98 : Data signal of img_buf_ddr
--        bit 31~0 - img_buf_ddr[63:32] (Read/Write)
-- 0x9c : reserved
-- 0xa0 : Data signal of height
--        bit 31~0 - height[31:0] (Read/Write)
-- 0xa4 : reserved
-- 0xa8 : Data signal of width
--        bit 31~0 - width[31:0] (Read/Write)
-- 0xac : reserved
-- (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

architecture behave of zero_dce_accel_control_s_axi is
    type states is (wridle, wrdata, wrresp, wrreset, rdidle, rddata, rdreset);  -- read and write fsm states
    signal wstate  : states := wrreset;
    signal rstate  : states := rdreset;
    signal wnext, rnext: states;
    constant ADDR_IN_IMG_DATA_0             : INTEGER := 16#10#;
    constant ADDR_IN_IMG_DATA_1             : INTEGER := 16#14#;
    constant ADDR_IN_IMG_CTRL               : INTEGER := 16#18#;
    constant ADDR_OUT_IMG_DATA_0            : INTEGER := 16#1c#;
    constant ADDR_OUT_IMG_DATA_1            : INTEGER := 16#20#;
    constant ADDR_OUT_IMG_CTRL              : INTEGER := 16#24#;
    constant ADDR_LOWRES_DDR_DATA_0         : INTEGER := 16#28#;
    constant ADDR_LOWRES_DDR_DATA_1         : INTEGER := 16#2c#;
    constant ADDR_LOWRES_DDR_CTRL           : INTEGER := 16#30#;
    constant ADDR_X1_STORE_DDR_DATA_0       : INTEGER := 16#34#;
    constant ADDR_X1_STORE_DDR_DATA_1       : INTEGER := 16#38#;
    constant ADDR_X1_STORE_DDR_CTRL         : INTEGER := 16#3c#;
    constant ADDR_X2_STORE_DDR_DATA_0       : INTEGER := 16#40#;
    constant ADDR_X2_STORE_DDR_DATA_1       : INTEGER := 16#44#;
    constant ADDR_X2_STORE_DDR_CTRL         : INTEGER := 16#48#;
    constant ADDR_X3_STORE_DDR_DATA_0       : INTEGER := 16#4c#;
    constant ADDR_X3_STORE_DDR_DATA_1       : INTEGER := 16#50#;
    constant ADDR_X3_STORE_DDR_CTRL         : INTEGER := 16#54#;
    constant ADDR_X4_STORE_DDR_DATA_0       : INTEGER := 16#58#;
    constant ADDR_X4_STORE_DDR_DATA_1       : INTEGER := 16#5c#;
    constant ADDR_X4_STORE_DDR_CTRL         : INTEGER := 16#60#;
    constant ADDR_X5_STORE_DDR_DATA_0       : INTEGER := 16#64#;
    constant ADDR_X5_STORE_DDR_DATA_1       : INTEGER := 16#68#;
    constant ADDR_X5_STORE_DDR_CTRL         : INTEGER := 16#6c#;
    constant ADDR_X6_STORE_DDR_DATA_0       : INTEGER := 16#70#;
    constant ADDR_X6_STORE_DDR_DATA_1       : INTEGER := 16#74#;
    constant ADDR_X6_STORE_DDR_CTRL         : INTEGER := 16#78#;
    constant ADDR_CURVE_BUF_LOW_DDR_DATA_0  : INTEGER := 16#7c#;
    constant ADDR_CURVE_BUF_LOW_DDR_DATA_1  : INTEGER := 16#80#;
    constant ADDR_CURVE_BUF_LOW_DDR_CTRL    : INTEGER := 16#84#;
    constant ADDR_CURVE_BUF_HIGH_DDR_DATA_0 : INTEGER := 16#88#;
    constant ADDR_CURVE_BUF_HIGH_DDR_DATA_1 : INTEGER := 16#8c#;
    constant ADDR_CURVE_BUF_HIGH_DDR_CTRL   : INTEGER := 16#90#;
    constant ADDR_IMG_BUF_DDR_DATA_0        : INTEGER := 16#94#;
    constant ADDR_IMG_BUF_DDR_DATA_1        : INTEGER := 16#98#;
    constant ADDR_IMG_BUF_DDR_CTRL          : INTEGER := 16#9c#;
    constant ADDR_HEIGHT_DATA_0             : INTEGER := 16#a0#;
    constant ADDR_HEIGHT_CTRL               : INTEGER := 16#a4#;
    constant ADDR_WIDTH_DATA_0              : INTEGER := 16#a8#;
    constant ADDR_WIDTH_CTRL                : INTEGER := 16#ac#;
    constant ADDR_BITS         : INTEGER := 8;

    signal waddr               : UNSIGNED(ADDR_BITS-1 downto 0);
    signal wmask               : UNSIGNED(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal aw_hs               : STD_LOGIC;
    signal w_hs                : STD_LOGIC;
    signal rdata_data          : UNSIGNED(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal ar_hs               : STD_LOGIC;
    signal raddr               : UNSIGNED(ADDR_BITS-1 downto 0);
    signal AWREADY_t           : STD_LOGIC;
    signal WREADY_t            : STD_LOGIC;
    signal ARREADY_t           : STD_LOGIC;
    signal RVALID_t            : STD_LOGIC;
    -- internal registers
    signal int_in_img          : UNSIGNED(63 downto 0) := (others => '0');
    signal int_out_img         : UNSIGNED(63 downto 0) := (others => '0');
    signal int_lowres_ddr      : UNSIGNED(63 downto 0) := (others => '0');
    signal int_x1_store_ddr    : UNSIGNED(63 downto 0) := (others => '0');
    signal int_x2_store_ddr    : UNSIGNED(63 downto 0) := (others => '0');
    signal int_x3_store_ddr    : UNSIGNED(63 downto 0) := (others => '0');
    signal int_x4_store_ddr    : UNSIGNED(63 downto 0) := (others => '0');
    signal int_x5_store_ddr    : UNSIGNED(63 downto 0) := (others => '0');
    signal int_x6_store_ddr    : UNSIGNED(63 downto 0) := (others => '0');
    signal int_curve_buf_low_ddr : UNSIGNED(63 downto 0) := (others => '0');
    signal int_curve_buf_high_ddr : UNSIGNED(63 downto 0) := (others => '0');
    signal int_img_buf_ddr     : UNSIGNED(63 downto 0) := (others => '0');
    signal int_height          : UNSIGNED(31 downto 0) := (others => '0');
    signal int_width           : UNSIGNED(31 downto 0) := (others => '0');


begin
-- ----------------------- Instantiation------------------


-- ----------------------- AXI WRITE ---------------------
    AWREADY_t <=  '1' when wstate = wridle else '0';
    AWREADY   <=  AWREADY_t;
    WREADY_t  <=  '1' when wstate = wrdata else '0';
    WREADY    <=  WREADY_t;
    BRESP     <=  "00";  -- OKAY
    BVALID    <=  '1' when wstate = wrresp else '0';
    wmask     <=  (31 downto 24 => WSTRB(3), 23 downto 16 => WSTRB(2), 15 downto 8 => WSTRB(1), 7 downto 0 => WSTRB(0));
    aw_hs     <=  AWVALID and AWREADY_t;
    w_hs      <=  WVALID and WREADY_t;

    -- write FSM
    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                wstate <= wrreset;
            elsif (ACLK_EN = '1') then
                wstate <= wnext;
            end if;
        end if;
    end process;

    process (wstate, AWVALID, WVALID, BREADY)
    begin
        case (wstate) is
        when wridle =>
            if (AWVALID = '1') then
                wnext <= wrdata;
            else
                wnext <= wridle;
            end if;
        when wrdata =>
            if (WVALID = '1') then
                wnext <= wrresp;
            else
                wnext <= wrdata;
            end if;
        when wrresp =>
            if (BREADY = '1') then
                wnext <= wridle;
            else
                wnext <= wrresp;
            end if;
        when others =>
            wnext <= wridle;
        end case;
    end process;

    waddr_proc : process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (aw_hs = '1') then
                    waddr <= UNSIGNED(AWADDR(ADDR_BITS-1 downto 2) & (1 downto 0 => '0'));
                end if;
            end if;
        end if;
    end process;

-- ----------------------- AXI READ ----------------------
    ARREADY_t <= '1' when (rstate = rdidle) else '0';
    ARREADY <= ARREADY_t;
    RDATA   <= STD_LOGIC_VECTOR(rdata_data);
    RRESP   <= "00";  -- OKAY
    RVALID_t  <= '1' when (rstate = rddata) else '0';
    RVALID    <= RVALID_t;
    ar_hs   <= ARVALID and ARREADY_t;
    raddr   <= UNSIGNED(ARADDR(ADDR_BITS-1 downto 0));

    -- read FSM
    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                rstate <= rdreset;
            elsif (ACLK_EN = '1') then
                rstate <= rnext;
            end if;
        end if;
    end process;

    process (rstate, ARVALID, RREADY, RVALID_t)
    begin
        case (rstate) is
        when rdidle =>
            if (ARVALID = '1') then
                rnext <= rddata;
            else
                rnext <= rdidle;
            end if;
        when rddata =>
            if (RREADY = '1' and RVALID_t = '1') then
                rnext <= rdidle;
            else
                rnext <= rddata;
            end if;
        when others =>
            rnext <= rdidle;
        end case;
    end process;

    rdata_proc : process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    rdata_data <= (others => '0');
                    case (TO_INTEGER(raddr)) is
                    when ADDR_IN_IMG_DATA_0 =>
                        rdata_data <= RESIZE(int_in_img(31 downto 0), 32);
                    when ADDR_IN_IMG_DATA_1 =>
                        rdata_data <= RESIZE(int_in_img(63 downto 32), 32);
                    when ADDR_OUT_IMG_DATA_0 =>
                        rdata_data <= RESIZE(int_out_img(31 downto 0), 32);
                    when ADDR_OUT_IMG_DATA_1 =>
                        rdata_data <= RESIZE(int_out_img(63 downto 32), 32);
                    when ADDR_LOWRES_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_lowres_ddr(31 downto 0), 32);
                    when ADDR_LOWRES_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_lowres_ddr(63 downto 32), 32);
                    when ADDR_X1_STORE_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_x1_store_ddr(31 downto 0), 32);
                    when ADDR_X1_STORE_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_x1_store_ddr(63 downto 32), 32);
                    when ADDR_X2_STORE_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_x2_store_ddr(31 downto 0), 32);
                    when ADDR_X2_STORE_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_x2_store_ddr(63 downto 32), 32);
                    when ADDR_X3_STORE_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_x3_store_ddr(31 downto 0), 32);
                    when ADDR_X3_STORE_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_x3_store_ddr(63 downto 32), 32);
                    when ADDR_X4_STORE_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_x4_store_ddr(31 downto 0), 32);
                    when ADDR_X4_STORE_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_x4_store_ddr(63 downto 32), 32);
                    when ADDR_X5_STORE_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_x5_store_ddr(31 downto 0), 32);
                    when ADDR_X5_STORE_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_x5_store_ddr(63 downto 32), 32);
                    when ADDR_X6_STORE_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_x6_store_ddr(31 downto 0), 32);
                    when ADDR_X6_STORE_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_x6_store_ddr(63 downto 32), 32);
                    when ADDR_CURVE_BUF_LOW_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_curve_buf_low_ddr(31 downto 0), 32);
                    when ADDR_CURVE_BUF_LOW_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_curve_buf_low_ddr(63 downto 32), 32);
                    when ADDR_CURVE_BUF_HIGH_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_curve_buf_high_ddr(31 downto 0), 32);
                    when ADDR_CURVE_BUF_HIGH_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_curve_buf_high_ddr(63 downto 32), 32);
                    when ADDR_IMG_BUF_DDR_DATA_0 =>
                        rdata_data <= RESIZE(int_img_buf_ddr(31 downto 0), 32);
                    when ADDR_IMG_BUF_DDR_DATA_1 =>
                        rdata_data <= RESIZE(int_img_buf_ddr(63 downto 32), 32);
                    when ADDR_HEIGHT_DATA_0 =>
                        rdata_data <= RESIZE(int_height(31 downto 0), 32);
                    when ADDR_WIDTH_DATA_0 =>
                        rdata_data <= RESIZE(int_width(31 downto 0), 32);
                    when others =>
                        NULL;
                    end case;
                end if;
            end if;
        end if;
    end process;

-- ----------------------- Register logic ----------------
    in_img               <= STD_LOGIC_VECTOR(int_in_img);
    out_img              <= STD_LOGIC_VECTOR(int_out_img);
    lowres_ddr           <= STD_LOGIC_VECTOR(int_lowres_ddr);
    x1_store_ddr         <= STD_LOGIC_VECTOR(int_x1_store_ddr);
    x2_store_ddr         <= STD_LOGIC_VECTOR(int_x2_store_ddr);
    x3_store_ddr         <= STD_LOGIC_VECTOR(int_x3_store_ddr);
    x4_store_ddr         <= STD_LOGIC_VECTOR(int_x4_store_ddr);
    x5_store_ddr         <= STD_LOGIC_VECTOR(int_x5_store_ddr);
    x6_store_ddr         <= STD_LOGIC_VECTOR(int_x6_store_ddr);
    curve_buf_low_ddr    <= STD_LOGIC_VECTOR(int_curve_buf_low_ddr);
    curve_buf_high_ddr   <= STD_LOGIC_VECTOR(int_curve_buf_high_ddr);
    img_buf_ddr          <= STD_LOGIC_VECTOR(int_img_buf_ddr);
    height               <= STD_LOGIC_VECTOR(int_height);
    width                <= STD_LOGIC_VECTOR(int_width);

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_in_img(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_IN_IMG_DATA_0) then
                    int_in_img(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_in_img(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_in_img(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_IN_IMG_DATA_1) then
                    int_in_img(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_in_img(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_out_img(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OUT_IMG_DATA_0) then
                    int_out_img(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_out_img(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_out_img(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OUT_IMG_DATA_1) then
                    int_out_img(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_out_img(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lowres_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LOWRES_DDR_DATA_0) then
                    int_lowres_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_lowres_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lowres_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LOWRES_DDR_DATA_1) then
                    int_lowres_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_lowres_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x1_store_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X1_STORE_DDR_DATA_0) then
                    int_x1_store_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x1_store_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x1_store_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X1_STORE_DDR_DATA_1) then
                    int_x1_store_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x1_store_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x2_store_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X2_STORE_DDR_DATA_0) then
                    int_x2_store_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x2_store_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x2_store_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X2_STORE_DDR_DATA_1) then
                    int_x2_store_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x2_store_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x3_store_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X3_STORE_DDR_DATA_0) then
                    int_x3_store_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x3_store_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x3_store_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X3_STORE_DDR_DATA_1) then
                    int_x3_store_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x3_store_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x4_store_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X4_STORE_DDR_DATA_0) then
                    int_x4_store_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x4_store_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x4_store_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X4_STORE_DDR_DATA_1) then
                    int_x4_store_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x4_store_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x5_store_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X5_STORE_DDR_DATA_0) then
                    int_x5_store_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x5_store_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x5_store_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X5_STORE_DDR_DATA_1) then
                    int_x5_store_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x5_store_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x6_store_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X6_STORE_DDR_DATA_0) then
                    int_x6_store_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x6_store_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_x6_store_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_X6_STORE_DDR_DATA_1) then
                    int_x6_store_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_x6_store_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_curve_buf_low_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_CURVE_BUF_LOW_DDR_DATA_0) then
                    int_curve_buf_low_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_curve_buf_low_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_curve_buf_low_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_CURVE_BUF_LOW_DDR_DATA_1) then
                    int_curve_buf_low_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_curve_buf_low_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_curve_buf_high_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_CURVE_BUF_HIGH_DDR_DATA_0) then
                    int_curve_buf_high_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_curve_buf_high_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_curve_buf_high_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_CURVE_BUF_HIGH_DDR_DATA_1) then
                    int_curve_buf_high_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_curve_buf_high_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_img_buf_ddr(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_IMG_BUF_DDR_DATA_0) then
                    int_img_buf_ddr(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_img_buf_ddr(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_img_buf_ddr(63 downto 32) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_IMG_BUF_DDR_DATA_1) then
                    int_img_buf_ddr(63 downto 32) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_img_buf_ddr(63 downto 32));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_height(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_HEIGHT_DATA_0) then
                    int_height(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_height(31 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_width(31 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_WIDTH_DATA_0) then
                    int_width(31 downto 0) <= (UNSIGNED(WDATA(31 downto 0)) and wmask(31 downto 0)) or ((not wmask(31 downto 0)) and int_width(31 downto 0));
                end if;
            end if;
        end if;
    end process;


-- ----------------------- Memory logic ------------------

end architecture behave;
