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
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {50129 ps} 0}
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
WaveRestoreZoom {0 ps} {4620 ns}
