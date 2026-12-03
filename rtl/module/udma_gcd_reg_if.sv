`define REG_RX_SADDR     5'b00000 //BASEADDR+0x00
`define REG_RX_SIZE      5'b00001 //BASEADDR+0x04
`define REG_RX_CFG       5'b00010 //BASEADDR+0x08
`define REG_RX_INTCFG    5'b00011 //BASEADDR+0x0C

`define REG_TX_SADDR     5'b00100 //BASEADDR+0x10
`define REG_TX_SIZE      5'b00101 //BASEADDR+0x14
`define REG_TX_CFG       5'b00110 //BASEADDR+0x18
`define REG_TX_INTCFG    5'b00111 //BASEADDR+0x1C

`define REG_DATA_A       5'b01000 //BASEADDR+0x20
`define REG_DATA_B       5'b01001 //BASEADDR+0x24
`define REG_GCD_CFG      5'b01010 //BASEADDR+0x28
`define REG_DATA_R       5'b01011 //BASEADDR+0x2C

module udma_gcd_reg_if
    (
        input  logic 	                  clk_i,
        input  logic   	                  rstn_i,

        input  logic               [31:0] cfg_data_i,
        input  logic                [4:0] cfg_addr_i,
        input  logic                      cfg_valid_i,
        input  logic                      cfg_rwn_i,
        output logic               [31:0] cfg_data_o,
        output logic                      cfg_ready_o,

        output logic                      gcd_start_o,
        output logic               [31:0] gcd_data_a_o,
        output logic               [31:0] gcd_data_b_o,
        input  logic                      gcd_ready_i,
        input  logic                      gcd_done_i,
        input  logic               [31:0] gcd_data_r_i
    );

    logic                [4:0] s_wr_addr;
    logic                [4:0] s_rd_addr;
    
    logic               [31:0] r_gcd_data_a;
    logic               [31:0] r_gcd_data_b;
    logic               [31:0] r_gcd_data_r;

    logic                      r_start;

    assign s_wr_addr = (cfg_valid_i & ~cfg_rwn_i) ? cfg_addr_i : 5'h0;
    assign s_rd_addr = (cfg_valid_i &  cfg_rwn_i) ? cfg_addr_i : 5'h0;

    always_ff @(posedge clk_i, negedge rstn_i)
    begin
        if(~rstn_i)
        begin
            r_gcd_data_a <= 'h0;
            r_gcd_data_b <= 'h0;
            r_gcd_data_r <= 'h0;
            r_start <= 0;
        end
        else
        begin
            if (cfg_valid_i & ~cfg_rwn_i)
            begin
                case (s_wr_addr)
                    `REG_DATA_A:
                        r_gcd_data_a <= cfg_data_i;
                    `REG_DATA_B:
                        r_gcd_data_b <= cfg_data_i;
                    `REG_GCD_CFG:
                        r_start <= 1;
                endcase
            end
            else
            begin
                r_start <= 0;
            end

            if (gcd_done_i)
            begin
                r_gcd_data_r <= gcd_data_r_i;
            end
        end
    end //always

    always_comb
    begin
        cfg_data_o = 32'h0;
        case (s_rd_addr)
            `REG_GCD_CFG:
                cfg_data_o = {31'd0, gcd_ready_i};
            `REG_DATA_R:
                cfg_data_o = r_gcd_data_r;
            default:
                cfg_data_o = 'h0;
        endcase
    end

    assign cfg_ready_o  = 1'b1;

    assign gcd_start_o = r_start;
    assign gcd_data_a_o = r_gcd_data_a;
    assign gcd_data_b_o = r_gcd_data_b;

endmodule
