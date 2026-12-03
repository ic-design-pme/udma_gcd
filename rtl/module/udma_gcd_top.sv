module udma_gcd_top
    (
        input  logic                      sys_clk_i,
        input  logic                      periph_clk_i,
	    input  logic   	                  rstn_i,

        input  logic               [31:0] cfg_data_i,
        input  logic                [4:0] cfg_addr_i,
        input  logic                      cfg_valid_i,
        input  logic                      cfg_rwn_i,
        output logic                      cfg_ready_o,
        output logic               [31:0] cfg_data_o
    );

    logic gcd_start_o;
    logic [31:0] gcd_data_a_o;
    logic [31:0] gcd_data_b_o;
    logic gcd_ready_i;
    logic gcd_done_i;
    logic [31:0] gcd_data_r_i;

    udma_gcd_reg_if u_reg_if
    (
        .clk_i              ( sys_clk_i           ),
        .rstn_i             ( rstn_i              ),

        .cfg_data_i         ( cfg_data_i          ),
        .cfg_addr_i         ( cfg_addr_i          ),
        .cfg_valid_i        ( cfg_valid_i         ),
        .cfg_rwn_i          ( cfg_rwn_i           ),
        .cfg_ready_o        ( cfg_ready_o         ),
        .cfg_data_o         ( cfg_data_o          ),

        .gcd_start_o(gcd_start_o),
        .gcd_data_a_o(gcd_data_a_o),
        .gcd_data_b_o(gcd_data_b_o),
        .gcd_ready_i(gcd_ready_i),
        .gcd_done_i(gcd_done_i),
        .gcd_data_r_i(gcd_data_r_i)
    );

    gcd_core gcd_core_0
    (
        .clk(sys_clk_i),
        .rst_n(rstn_i),
        .start(gcd_start_o),
        .a(gcd_data_a_o),
        .b(gcd_data_b_o),
        .ready(gcd_ready_i),
        .done(gcd_done_i),
        .r(gcd_data_r_i)
    );

endmodule
