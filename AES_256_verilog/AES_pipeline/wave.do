onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group TB /AES_TB/kt
add wave -noupdate -expand -group TB /AES_TB/pt
add wave -noupdate -expand -group TB /AES_TB/ct
add wave -noupdate -expand -group TB /AES_TB/nrst
add wave -noupdate -expand -group TB /AES_TB/clk
add wave -noupdate -expand -group AES /AES_TB/u1/nrst
add wave -noupdate -expand -group AES /AES_TB/u1/clk
add wave -noupdate -expand -group AES /AES_TB/u1/din
add wave -noupdate -expand -group AES /AES_TB/u1/k
add wave -noupdate -expand -group AES /AES_TB/u1/dout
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
sim:/AES_TB/u1/nrst \
sim:/AES_TB/u1/clk \
sim:/AES_TB/u1/din \
sim:/AES_TB/u1/k \
sim:/AES_TB/u1/dout 
add wave -position insertpoint  \
sim:/AES_TB/u1/ro \
sim:/AES_TB/u1/ko \
sim:/AES_TB/u1/ror \
sim:/AES_TB/u1/kor \
sim:/AES_TB/u1/kor2 \
sim:/AES_TB/u1/k1 \
sim:/AES_TB/u1/k2 \
sim:/AES_TB/u1/i