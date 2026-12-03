`timescale 1ns/1ps

module udma_gcd_top_tb();
    localparam T_soc = 50;
    localparam T_per = 100;

    logic soc_clk;
    logic per_clk;
    logic rstn;

    logic [31:0] cfg_data_i;
    logic [4:0] cfg_addr_i;
    logic cfg_valid_i;
    logic cfg_rwn_i;
    logic cfg_ready_o;
    logic [31:0] cfg_data_o;

    udma_gcd_top dut
    (
        .sys_clk_i(soc_clk),
        .periph_clk_i(per_clk),
        .rstn_i(rstn),

        .cfg_data_i(cfg_data_i),
        .cfg_addr_i(cfg_addr_i),
        .cfg_valid_i(cfg_valid_i),
        .cfg_rwn_i(cfg_rwn_i),
        .cfg_ready_o(),
        .cfg_data_o()
    );

    always
    begin
        soc_clk = 0;
        #(T_soc/2);
        soc_clk = 1;
        #(T_soc/2);
    end

    always
    begin
        per_clk = 0;
        #(T_per/2);
        per_clk = 1;
        #(T_per/2);
    end

    initial
    begin
        cfg_data_i = 0;
        cfg_addr_i = 0;
        cfg_valid_i = 0;
        cfg_rwn_i = 1;

        rstn = 0;
        #(T_soc*10);
        rstn = 1;
        #(T_soc*10);

        apb_udma_cfg_write(5'b01000, 32'd35);
        apb_udma_cfg_write(5'b01001, 32'd25);
        apb_udma_cfg_write(5'b01010, 0);
        #(T_soc*100);
        apb_udma_cfg_read(5'b01011);

        apb_udma_cfg_write(5'b01000, 32'd128);
        apb_udma_cfg_write(5'b01001, 32'd8);
        apb_udma_cfg_write(5'b01010, 0);
        #(T_soc*100);
        apb_udma_cfg_read(5'b01011);

        #(T_soc*100);

        $stop;
    end

    task apb_udma_cfg_write;
        input [4:0] cfg_addr;
        input [31:0] cfg_data; 
        begin
            cfg_addr_i = cfg_addr;
            cfg_data_i = cfg_data;
            cfg_rwn_i = 0;
            #T_soc;
            cfg_valid_i = 1;
            #T_soc;
            cfg_addr_i = 0;
            cfg_data_i = 0;
            cfg_rwn_i = 1;
            cfg_valid_i = 0;
            #T_soc;
        end
    endtask

    task apb_udma_cfg_read;
        input [31:0] cfg_addr;
        begin
            cfg_addr_i = cfg_addr;
            cfg_rwn_i = 1;
            #T_soc;
            cfg_valid_i = 1;
            #T_soc;
            cfg_addr_i = 0;
            cfg_valid_i = 0;
            #T_soc;
        end
    endtask

endmodule
