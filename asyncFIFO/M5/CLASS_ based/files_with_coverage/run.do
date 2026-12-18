###vlib work
###vlog -lint write_pointer.sv
###vlog -lint read_pointer.sv
###vlog -lint synchronizer.sv
###vlog -lint fifo_memory.sv
###vlog -lint async_fifo_top.sv

###vlog -lint async_fifo_interface.sv
###vlog -lint transaction.sv
##vlog -lint generator.sv
##vlog -lint driver.sv
##vlog -lint monitor_out.sv
##vlog -lint scoreboard.sv
##vlog -lint env.sv
###vlog -lint tb_async_fifo_top.sv 
##vsim -c tb_async_fifo_top -voptargs="+cover=bcesfx"
##coverage report -code bcesft
##coverage report -codeAll

# Clean up previous library
vdel -all -lib work
vlib work

# Compile design files
vlog -sv +cover=sbce fifo_memory.sv
vlog -sv +cover=sbce write_pointer.sv
vlog -sv +cover=sbce read_pointer.sv
vlog -sv +cover=sbce synchronizer.sv
vlog -sv +cover=sbce async_fifo_top.sv

# Compile interface and transaction
vlog -sv +cover=sbce async_fifo_interface.sv
vlog -sv +cover=sbce transaction.sv

# Compile UVM-style verification components
vlog -sv +cover=sbce generator.sv
vlog -sv +cover=sbce driver.sv
vlog -sv +cover=sbce monitor_out.sv
vlog -sv +cover=sbce scoreboard.sv
vlog -sv +cover=sbce env.sv

# Compile top-level testbench
vlog -sv +cover=sbce tb_async_fifo_top.sv

# Launch simulation
vsim -voptargs="+acc" -coverage work.tb_async_fifo_top

# Add all signals recursively to waveform window
add wave -r *

# Run the simulation until completion
run -all

# Save waveform file for GUI viewing
write wave async_fifo_waveform.wlf
puts "Saving"
# Save functional coverage report
coverage save -onexit async_fifo_coverage.ucdb


