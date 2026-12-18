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
transcript file "output.log"
# Clean up previous library
vdel -all -lib work
vlib work
#vlog +define+BUG -source -lint fifo_memory.sv
# Compile design files
vlog -sv +acc=rn +cover=bcesft async_fifo_top.sv
vlog -sv +acc=rn +cover=bcesft  read_pointer.sv
vlog -sv +acc=rn +cover=bcesft  write_pointer.sv
vlog -sv +acc=rn +cover=bcesft  synchronizer.sv
vlog -sv +acc=rn +cover=bcesft  fifo_memory.sv
vlog -sv +acc=rn +cover=bcesft  uvm_tb.sv

# Compile interface and transaction
vlog -sv +acc=rn +cover=bcesft async_fifo_interface.sv
vlog -sv +acc=rn +cover=bcesft uvm_seq_item.sv

# Compile UVM-style verification components
vlog -sv +acc=rn +cover=bcesft uvm_seq.sv
vlog -sv +acc=rn +cover=bcesft uvm_fifo_sequencer.sv
vlog -sv +acc=rn +cover=bcesft uvm_fifo_driver.sv
vlog -sv +acc=rn +cover=bcesft uvm_fifo_monitor.sv
vlog -sv +acc=rn +cover=bcesft uvm_fifo_scoreboard.sv
vlog -sv +acc=rn +cover=bcesft uvm_fifo_env.sv
vlog -sv +acc=rn +cover=bcesft uvm_fifo_agent.sv
# Compile top-level testbench
##vlog -sv +acc=rn +cover=bcesft uvm_tb.sv
vopt uvm_tb -o top_optimized +acc +cover=bcesft+async_fifo_top
vsim top_optimized -coverage
# Launch simulation
###vsim -voptargs="+acc" -coverage work.uvm_tb
run 1ns
# Add all signals recursively to waveform window
add wave -r /uvm_tb/*
#set NoQuitOnFinish 1
#onbreak {resume}
#transcript file "output.log"
# Run the simulation until completion
run -all

# Save waveform file for GUI viewing
write wave async_waveform.wlf
puts "Saving"
# Save functional coverage report
coverage save -onexit async_fifo_coverage.ucdb


coverage report -assert -binrhs -details -cvg

