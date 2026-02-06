// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
`timescale 1ns/1ps
module zero_dce_accel_control_s_axi
#(parameter
    C_S_AXI_ADDR_WIDTH = 8,
    C_S_AXI_DATA_WIDTH = 32
)(
    input  wire                          ACLK,
    input  wire                          ARESET,
    input  wire                          ACLK_EN,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] AWADDR,
    input  wire                          AWVALID,
    output wire                          AWREADY,
    input  wire [C_S_AXI_DATA_WIDTH-1:0] WDATA,
    input  wire [C_S_AXI_DATA_WIDTH/8-1:0] WSTRB,
    input  wire                          WVALID,
    output wire                          WREADY,
    output wire [1:0]                    BRESP,
    output wire                          BVALID,
    input  wire                          BREADY,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] ARADDR,
    input  wire                          ARVALID,
    output wire                          ARREADY,
    output wire [C_S_AXI_DATA_WIDTH-1:0] RDATA,
    output wire [1:0]                    RRESP,
    output wire                          RVALID,
    input  wire                          RREADY,
    output wire [63:0]                   in_img,
    output wire [63:0]                   out_img,
    output wire [63:0]                   lowres_ddr,
    output wire [63:0]                   x1_store_ddr,
    output wire [63:0]                   x2_store_ddr,
    output wire [63:0]                   x3_store_ddr,
    output wire [63:0]                   x4_store_ddr,
    output wire [63:0]                   x5_store_ddr,
    output wire [63:0]                   x6_store_ddr,
    output wire [63:0]                   curve_buf_low_ddr,
    output wire [63:0]                   curve_buf_high_ddr,
    output wire [63:0]                   img_buf_ddr,
    output wire [31:0]                   height,
    output wire [31:0]                   width
);
//------------------------Address Info-------------------
// Protocol Used: ap_ctrl_none
//
// 0x00 : reserved
// 0x04 : reserved
// 0x08 : reserved
// 0x0c : reserved
// 0x10 : Data signal of in_img
//        bit 31~0 - in_img[31:0] (Read/Write)
// 0x14 : Data signal of in_img
//        bit 31~0 - in_img[63:32] (Read/Write)
// 0x18 : reserved
// 0x1c : Data signal of out_img
//        bit 31~0 - out_img[31:0] (Read/Write)
// 0x20 : Data signal of out_img
//        bit 31~0 - out_img[63:32] (Read/Write)
// 0x24 : reserved
// 0x28 : Data signal of lowres_ddr
//        bit 31~0 - lowres_ddr[31:0] (Read/Write)
// 0x2c : Data signal of lowres_ddr
//        bit 31~0 - lowres_ddr[63:32] (Read/Write)
// 0x30 : reserved
// 0x34 : Data signal of x1_store_ddr
//        bit 31~0 - x1_store_ddr[31:0] (Read/Write)
// 0x38 : Data signal of x1_store_ddr
//        bit 31~0 - x1_store_ddr[63:32] (Read/Write)
// 0x3c : reserved
// 0x40 : Data signal of x2_store_ddr
//        bit 31~0 - x2_store_ddr[31:0] (Read/Write)
// 0x44 : Data signal of x2_store_ddr
//        bit 31~0 - x2_store_ddr[63:32] (Read/Write)
// 0x48 : reserved
// 0x4c : Data signal of x3_store_ddr
//        bit 31~0 - x3_store_ddr[31:0] (Read/Write)
// 0x50 : Data signal of x3_store_ddr
//        bit 31~0 - x3_store_ddr[63:32] (Read/Write)
// 0x54 : reserved
// 0x58 : Data signal of x4_store_ddr
//        bit 31~0 - x4_store_ddr[31:0] (Read/Write)
// 0x5c : Data signal of x4_store_ddr
//        bit 31~0 - x4_store_ddr[63:32] (Read/Write)
// 0x60 : reserved
// 0x64 : Data signal of x5_store_ddr
//        bit 31~0 - x5_store_ddr[31:0] (Read/Write)
// 0x68 : Data signal of x5_store_ddr
//        bit 31~0 - x5_store_ddr[63:32] (Read/Write)
// 0x6c : reserved
// 0x70 : Data signal of x6_store_ddr
//        bit 31~0 - x6_store_ddr[31:0] (Read/Write)
// 0x74 : Data signal of x6_store_ddr
//        bit 31~0 - x6_store_ddr[63:32] (Read/Write)
// 0x78 : reserved
// 0x7c : Data signal of curve_buf_low_ddr
//        bit 31~0 - curve_buf_low_ddr[31:0] (Read/Write)
// 0x80 : Data signal of curve_buf_low_ddr
//        bit 31~0 - curve_buf_low_ddr[63:32] (Read/Write)
// 0x84 : reserved
// 0x88 : Data signal of curve_buf_high_ddr
//        bit 31~0 - curve_buf_high_ddr[31:0] (Read/Write)
// 0x8c : Data signal of curve_buf_high_ddr
//        bit 31~0 - curve_buf_high_ddr[63:32] (Read/Write)
// 0x90 : reserved
// 0x94 : Data signal of img_buf_ddr
//        bit 31~0 - img_buf_ddr[31:0] (Read/Write)
// 0x98 : Data signal of img_buf_ddr
//        bit 31~0 - img_buf_ddr[63:32] (Read/Write)
// 0x9c : reserved
// 0xa0 : Data signal of height
//        bit 31~0 - height[31:0] (Read/Write)
// 0xa4 : reserved
// 0xa8 : Data signal of width
//        bit 31~0 - width[31:0] (Read/Write)
// 0xac : reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

//------------------------Parameter----------------------
localparam
    ADDR_IN_IMG_DATA_0             = 8'h10,
    ADDR_IN_IMG_DATA_1             = 8'h14,
    ADDR_IN_IMG_CTRL               = 8'h18,
    ADDR_OUT_IMG_DATA_0            = 8'h1c,
    ADDR_OUT_IMG_DATA_1            = 8'h20,
    ADDR_OUT_IMG_CTRL              = 8'h24,
    ADDR_LOWRES_DDR_DATA_0         = 8'h28,
    ADDR_LOWRES_DDR_DATA_1         = 8'h2c,
    ADDR_LOWRES_DDR_CTRL           = 8'h30,
    ADDR_X1_STORE_DDR_DATA_0       = 8'h34,
    ADDR_X1_STORE_DDR_DATA_1       = 8'h38,
    ADDR_X1_STORE_DDR_CTRL         = 8'h3c,
    ADDR_X2_STORE_DDR_DATA_0       = 8'h40,
    ADDR_X2_STORE_DDR_DATA_1       = 8'h44,
    ADDR_X2_STORE_DDR_CTRL         = 8'h48,
    ADDR_X3_STORE_DDR_DATA_0       = 8'h4c,
    ADDR_X3_STORE_DDR_DATA_1       = 8'h50,
    ADDR_X3_STORE_DDR_CTRL         = 8'h54,
    ADDR_X4_STORE_DDR_DATA_0       = 8'h58,
    ADDR_X4_STORE_DDR_DATA_1       = 8'h5c,
    ADDR_X4_STORE_DDR_CTRL         = 8'h60,
    ADDR_X5_STORE_DDR_DATA_0       = 8'h64,
    ADDR_X5_STORE_DDR_DATA_1       = 8'h68,
    ADDR_X5_STORE_DDR_CTRL         = 8'h6c,
    ADDR_X6_STORE_DDR_DATA_0       = 8'h70,
    ADDR_X6_STORE_DDR_DATA_1       = 8'h74,
    ADDR_X6_STORE_DDR_CTRL         = 8'h78,
    ADDR_CURVE_BUF_LOW_DDR_DATA_0  = 8'h7c,
    ADDR_CURVE_BUF_LOW_DDR_DATA_1  = 8'h80,
    ADDR_CURVE_BUF_LOW_DDR_CTRL    = 8'h84,
    ADDR_CURVE_BUF_HIGH_DDR_DATA_0 = 8'h88,
    ADDR_CURVE_BUF_HIGH_DDR_DATA_1 = 8'h8c,
    ADDR_CURVE_BUF_HIGH_DDR_CTRL   = 8'h90,
    ADDR_IMG_BUF_DDR_DATA_0        = 8'h94,
    ADDR_IMG_BUF_DDR_DATA_1        = 8'h98,
    ADDR_IMG_BUF_DDR_CTRL          = 8'h9c,
    ADDR_HEIGHT_DATA_0             = 8'ha0,
    ADDR_HEIGHT_CTRL               = 8'ha4,
    ADDR_WIDTH_DATA_0              = 8'ha8,
    ADDR_WIDTH_CTRL                = 8'hac,
    WRIDLE                         = 2'd0,
    WRDATA                         = 2'd1,
    WRRESP                         = 2'd2,
    WRRESET                        = 2'd3,
    RDIDLE                         = 2'd0,
    RDDATA                         = 2'd1,
    RDRESET                        = 2'd2,
    ADDR_BITS                = 8;

//------------------------Local signal-------------------
    reg  [1:0]                    wstate = WRRESET;
    reg  [1:0]                    wnext;
    reg  [ADDR_BITS-1:0]          waddr;
    wire [C_S_AXI_DATA_WIDTH-1:0] wmask;
    wire                          aw_hs;
    wire                          w_hs;
    reg  [1:0]                    rstate = RDRESET;
    reg  [1:0]                    rnext;
    reg  [C_S_AXI_DATA_WIDTH-1:0] rdata;
    wire                          ar_hs;
    wire [ADDR_BITS-1:0]          raddr;
    // internal registers
    reg  [63:0]                   int_in_img = 'b0;
    reg  [63:0]                   int_out_img = 'b0;
    reg  [63:0]                   int_lowres_ddr = 'b0;
    reg  [63:0]                   int_x1_store_ddr = 'b0;
    reg  [63:0]                   int_x2_store_ddr = 'b0;
    reg  [63:0]                   int_x3_store_ddr = 'b0;
    reg  [63:0]                   int_x4_store_ddr = 'b0;
    reg  [63:0]                   int_x5_store_ddr = 'b0;
    reg  [63:0]                   int_x6_store_ddr = 'b0;
    reg  [63:0]                   int_curve_buf_low_ddr = 'b0;
    reg  [63:0]                   int_curve_buf_high_ddr = 'b0;
    reg  [63:0]                   int_img_buf_ddr = 'b0;
    reg  [31:0]                   int_height = 'b0;
    reg  [31:0]                   int_width = 'b0;

//------------------------Instantiation------------------


//------------------------AXI write fsm------------------
assign AWREADY = (wstate == WRIDLE);
assign WREADY  = (wstate == WRDATA);
assign BRESP   = 2'b00;  // OKAY
assign BVALID  = (wstate == WRRESP);
assign wmask   = { {8{WSTRB[3]}}, {8{WSTRB[2]}}, {8{WSTRB[1]}}, {8{WSTRB[0]}} };
assign aw_hs   = AWVALID & AWREADY;
assign w_hs    = WVALID & WREADY;

// wstate
always @(posedge ACLK) begin
    if (ARESET)
        wstate <= WRRESET;
    else if (ACLK_EN)
        wstate <= wnext;
end

// wnext
always @(*) begin
    case (wstate)
        WRIDLE:
            if (AWVALID)
                wnext = WRDATA;
            else
                wnext = WRIDLE;
        WRDATA:
            if (WVALID)
                wnext = WRRESP;
            else
                wnext = WRDATA;
        WRRESP:
            if (BREADY)
                wnext = WRIDLE;
            else
                wnext = WRRESP;
        default:
            wnext = WRIDLE;
    endcase
end

// waddr
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (aw_hs)
            waddr <= {AWADDR[ADDR_BITS-1:2], {2{1'b0}}};
    end
end

//------------------------AXI read fsm-------------------
assign ARREADY = (rstate == RDIDLE);
assign RDATA   = rdata;
assign RRESP   = 2'b00;  // OKAY
assign RVALID  = (rstate == RDDATA);
assign ar_hs   = ARVALID & ARREADY;
assign raddr   = ARADDR[ADDR_BITS-1:0];

// rstate
always @(posedge ACLK) begin
    if (ARESET)
        rstate <= RDRESET;
    else if (ACLK_EN)
        rstate <= rnext;
end

// rnext
always @(*) begin
    case (rstate)
        RDIDLE:
            if (ARVALID)
                rnext = RDDATA;
            else
                rnext = RDIDLE;
        RDDATA:
            if (RREADY & RVALID)
                rnext = RDIDLE;
            else
                rnext = RDDATA;
        default:
            rnext = RDIDLE;
    endcase
end

// rdata
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (ar_hs) begin
            rdata <= 'b0;
            case (raddr)
                ADDR_IN_IMG_DATA_0: begin
                    rdata <= int_in_img[31:0];
                end
                ADDR_IN_IMG_DATA_1: begin
                    rdata <= int_in_img[63:32];
                end
                ADDR_OUT_IMG_DATA_0: begin
                    rdata <= int_out_img[31:0];
                end
                ADDR_OUT_IMG_DATA_1: begin
                    rdata <= int_out_img[63:32];
                end
                ADDR_LOWRES_DDR_DATA_0: begin
                    rdata <= int_lowres_ddr[31:0];
                end
                ADDR_LOWRES_DDR_DATA_1: begin
                    rdata <= int_lowres_ddr[63:32];
                end
                ADDR_X1_STORE_DDR_DATA_0: begin
                    rdata <= int_x1_store_ddr[31:0];
                end
                ADDR_X1_STORE_DDR_DATA_1: begin
                    rdata <= int_x1_store_ddr[63:32];
                end
                ADDR_X2_STORE_DDR_DATA_0: begin
                    rdata <= int_x2_store_ddr[31:0];
                end
                ADDR_X2_STORE_DDR_DATA_1: begin
                    rdata <= int_x2_store_ddr[63:32];
                end
                ADDR_X3_STORE_DDR_DATA_0: begin
                    rdata <= int_x3_store_ddr[31:0];
                end
                ADDR_X3_STORE_DDR_DATA_1: begin
                    rdata <= int_x3_store_ddr[63:32];
                end
                ADDR_X4_STORE_DDR_DATA_0: begin
                    rdata <= int_x4_store_ddr[31:0];
                end
                ADDR_X4_STORE_DDR_DATA_1: begin
                    rdata <= int_x4_store_ddr[63:32];
                end
                ADDR_X5_STORE_DDR_DATA_0: begin
                    rdata <= int_x5_store_ddr[31:0];
                end
                ADDR_X5_STORE_DDR_DATA_1: begin
                    rdata <= int_x5_store_ddr[63:32];
                end
                ADDR_X6_STORE_DDR_DATA_0: begin
                    rdata <= int_x6_store_ddr[31:0];
                end
                ADDR_X6_STORE_DDR_DATA_1: begin
                    rdata <= int_x6_store_ddr[63:32];
                end
                ADDR_CURVE_BUF_LOW_DDR_DATA_0: begin
                    rdata <= int_curve_buf_low_ddr[31:0];
                end
                ADDR_CURVE_BUF_LOW_DDR_DATA_1: begin
                    rdata <= int_curve_buf_low_ddr[63:32];
                end
                ADDR_CURVE_BUF_HIGH_DDR_DATA_0: begin
                    rdata <= int_curve_buf_high_ddr[31:0];
                end
                ADDR_CURVE_BUF_HIGH_DDR_DATA_1: begin
                    rdata <= int_curve_buf_high_ddr[63:32];
                end
                ADDR_IMG_BUF_DDR_DATA_0: begin
                    rdata <= int_img_buf_ddr[31:0];
                end
                ADDR_IMG_BUF_DDR_DATA_1: begin
                    rdata <= int_img_buf_ddr[63:32];
                end
                ADDR_HEIGHT_DATA_0: begin
                    rdata <= int_height[31:0];
                end
                ADDR_WIDTH_DATA_0: begin
                    rdata <= int_width[31:0];
                end
            endcase
        end
    end
end


//------------------------Register logic-----------------
assign in_img             = int_in_img;
assign out_img            = int_out_img;
assign lowres_ddr         = int_lowres_ddr;
assign x1_store_ddr       = int_x1_store_ddr;
assign x2_store_ddr       = int_x2_store_ddr;
assign x3_store_ddr       = int_x3_store_ddr;
assign x4_store_ddr       = int_x4_store_ddr;
assign x5_store_ddr       = int_x5_store_ddr;
assign x6_store_ddr       = int_x6_store_ddr;
assign curve_buf_low_ddr  = int_curve_buf_low_ddr;
assign curve_buf_high_ddr = int_curve_buf_high_ddr;
assign img_buf_ddr        = int_img_buf_ddr;
assign height             = int_height;
assign width              = int_width;
// int_in_img[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_in_img[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_IN_IMG_DATA_0)
            int_in_img[31:0] <= (WDATA[31:0] & wmask) | (int_in_img[31:0] & ~wmask);
    end
end

// int_in_img[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_in_img[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_IN_IMG_DATA_1)
            int_in_img[63:32] <= (WDATA[31:0] & wmask) | (int_in_img[63:32] & ~wmask);
    end
end

// int_out_img[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_out_img[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OUT_IMG_DATA_0)
            int_out_img[31:0] <= (WDATA[31:0] & wmask) | (int_out_img[31:0] & ~wmask);
    end
end

// int_out_img[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_out_img[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OUT_IMG_DATA_1)
            int_out_img[63:32] <= (WDATA[31:0] & wmask) | (int_out_img[63:32] & ~wmask);
    end
end

// int_lowres_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lowres_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LOWRES_DDR_DATA_0)
            int_lowres_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_lowres_ddr[31:0] & ~wmask);
    end
end

// int_lowres_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_lowres_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LOWRES_DDR_DATA_1)
            int_lowres_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_lowres_ddr[63:32] & ~wmask);
    end
end

// int_x1_store_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_x1_store_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X1_STORE_DDR_DATA_0)
            int_x1_store_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_x1_store_ddr[31:0] & ~wmask);
    end
end

// int_x1_store_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_x1_store_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X1_STORE_DDR_DATA_1)
            int_x1_store_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_x1_store_ddr[63:32] & ~wmask);
    end
end

// int_x2_store_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_x2_store_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X2_STORE_DDR_DATA_0)
            int_x2_store_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_x2_store_ddr[31:0] & ~wmask);
    end
end

// int_x2_store_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_x2_store_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X2_STORE_DDR_DATA_1)
            int_x2_store_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_x2_store_ddr[63:32] & ~wmask);
    end
end

// int_x3_store_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_x3_store_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X3_STORE_DDR_DATA_0)
            int_x3_store_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_x3_store_ddr[31:0] & ~wmask);
    end
end

// int_x3_store_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_x3_store_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X3_STORE_DDR_DATA_1)
            int_x3_store_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_x3_store_ddr[63:32] & ~wmask);
    end
end

// int_x4_store_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_x4_store_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X4_STORE_DDR_DATA_0)
            int_x4_store_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_x4_store_ddr[31:0] & ~wmask);
    end
end

// int_x4_store_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_x4_store_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X4_STORE_DDR_DATA_1)
            int_x4_store_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_x4_store_ddr[63:32] & ~wmask);
    end
end

// int_x5_store_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_x5_store_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X5_STORE_DDR_DATA_0)
            int_x5_store_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_x5_store_ddr[31:0] & ~wmask);
    end
end

// int_x5_store_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_x5_store_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X5_STORE_DDR_DATA_1)
            int_x5_store_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_x5_store_ddr[63:32] & ~wmask);
    end
end

// int_x6_store_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_x6_store_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X6_STORE_DDR_DATA_0)
            int_x6_store_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_x6_store_ddr[31:0] & ~wmask);
    end
end

// int_x6_store_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_x6_store_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_X6_STORE_DDR_DATA_1)
            int_x6_store_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_x6_store_ddr[63:32] & ~wmask);
    end
end

// int_curve_buf_low_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_curve_buf_low_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_CURVE_BUF_LOW_DDR_DATA_0)
            int_curve_buf_low_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_curve_buf_low_ddr[31:0] & ~wmask);
    end
end

// int_curve_buf_low_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_curve_buf_low_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_CURVE_BUF_LOW_DDR_DATA_1)
            int_curve_buf_low_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_curve_buf_low_ddr[63:32] & ~wmask);
    end
end

// int_curve_buf_high_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_curve_buf_high_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_CURVE_BUF_HIGH_DDR_DATA_0)
            int_curve_buf_high_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_curve_buf_high_ddr[31:0] & ~wmask);
    end
end

// int_curve_buf_high_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_curve_buf_high_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_CURVE_BUF_HIGH_DDR_DATA_1)
            int_curve_buf_high_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_curve_buf_high_ddr[63:32] & ~wmask);
    end
end

// int_img_buf_ddr[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_img_buf_ddr[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_IMG_BUF_DDR_DATA_0)
            int_img_buf_ddr[31:0] <= (WDATA[31:0] & wmask) | (int_img_buf_ddr[31:0] & ~wmask);
    end
end

// int_img_buf_ddr[63:32]
always @(posedge ACLK) begin
    if (ARESET)
        int_img_buf_ddr[63:32] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_IMG_BUF_DDR_DATA_1)
            int_img_buf_ddr[63:32] <= (WDATA[31:0] & wmask) | (int_img_buf_ddr[63:32] & ~wmask);
    end
end

// int_height[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_height[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_HEIGHT_DATA_0)
            int_height[31:0] <= (WDATA[31:0] & wmask) | (int_height[31:0] & ~wmask);
    end
end

// int_width[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_width[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_WIDTH_DATA_0)
            int_width[31:0] <= (WDATA[31:0] & wmask) | (int_width[31:0] & ~wmask);
    end
end


//------------------------Memory logic-------------------

endmodule
