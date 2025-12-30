onerror {resume}
quietly WaveActivateNextPane {} 0
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {875515 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 237
configure wave -valuecolwidth 178
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {962131 ps} {1001994 ps}

add wave -position insertpoint  \
sim:/AES_TB/kt \
sim:/AES_TB/pt \
sim:/AES_TB/expected \
sim:/AES_TB/ct \
sim:/AES_TB/nrst \
sim:/AES_TB/clk

add wave -position insertpoint  \
sim:/AES_TB/u1/IDLE \
sim:/AES_TB/u1/BUSY \
sim:/AES_TB/u1/FINISH \
sim:/AES_TB/u1/nrst \
sim:/AES_TB/u1/clk \
sim:/AES_TB/u1/din \
sim:/AES_TB/u1/k \
sim:/AES_TB/u1/start \
sim:/AES_TB/u1/dout \
sim:/AES_TB/u1/done \
sim:/AES_TB/u1/r0_out \
sim:/AES_TB/u1/rnd_out \
sim:/AES_TB/u1/ktemp_out \
sim:/AES_TB/u1/ktemp_out_reg \
sim:/AES_TB/u1/ktemp_in \
sim:/AES_TB/u1/rnd_out_reg \
sim:/AES_TB/u1/key_out_reg \
sim:/AES_TB/u1/rnd_in \
sim:/AES_TB/u1/key_in \
sim:/AES_TB/u1/state \
sim:/AES_TB/u1/nxt_state \
sim:/AES_TB/u1/cntr