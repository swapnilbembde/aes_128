vlog -reportprogress 300 -work work src/KeyGeneration.v
vlog -reportprogress 300 -work work src/mixcolumn.v
vlog -reportprogress 300 -work work src/sbox.v
vlog -reportprogress 300 -work work src/shiftrow.v
vlog -reportprogress 300 -work work src/subbytes.v
vlog -reportprogress 300 -work work src/rounds.v
vlog -reportprogress 300 -work work src/rounndlast.v
vlog -reportprogress 300 -work work src/aescipher.v
vlog -reportprogress 300 -work work aes_tb.v

vsim -gui -vopt work.AES_TB -voptargs=+acc

do wave.do

run 150 ns

configure wave -timelineunits ns
