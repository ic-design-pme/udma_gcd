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

    udma_gcd_reg_if u_reg_if
    (
        .clk_i              ( sys_clk_i           ),
        .rstn_i             ( rstn_i              ),

        .cfg_data_i         ( cfg_data_i          ),
        .cfg_addr_i         ( cfg_addr_i          ),
        .cfg_valid_i        ( cfg_valid_i         ),
        .cfg_rwn_i          ( cfg_rwn_i           ),
        .cfg_ready_o        ( cfg_ready_o         ),
        .cfg_data_o         ( cfg_data_o          )
    );

endmodule
