onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /udma_gcd_top_tb/dut/sys_clk_i
add wave -noupdate /udma_gcd_top_tb/dut/periph_clk_i
add wave -noupdate /udma_gcd_top_tb/dut/rstn_i
add wave -noupdate /udma_gcd_top_tb/dut/cfg_data_i
add wave -noupdate /udma_gcd_top_tb/dut/cfg_addr_i
add wave -noupdate /udma_gcd_top_tb/dut/cfg_valid_i
add wave -noupdate /udma_gcd_top_tb/dut/cfg_rwn_i
add wave -noupdate /udma_gcd_top_tb/dut/cfg_ready_o
add wave -noupdate /udma_gcd_top_tb/dut/cfg_data_o
add wave -noupdate /udma_gcd_top_tb/dut/u_reg_if/s_wr_addr
add wave -noupdate /udma_gcd_top_tb/dut/u_reg_if/s_rd_addr
add wave -noupdate -radix decimal /udma_gcd_top_tb/dut/u_reg_if/r_gcd_data_a
add wave -noupdate -radix decimal /udma_gcd_top_tb/dut/u_reg_if/r_gcd_data_b
add wave -noupdate /udma_gcd_top_tb/dut/u_reg_if/r_gcd_data_r
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/clk
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/rst_n
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/start
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/a
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/b
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/ready
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/done
add wave -noupdate /udma_gcd_top_tb/dut/gcd_core_0/r
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1100000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 2
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {1036834 ps} {2168978 ps}
