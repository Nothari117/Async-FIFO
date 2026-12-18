`timescale 1ns / 1ns
import uvm_pkg::*;

`include "uvm_macros.svh"
`include "uvm_seq_item.sv"
`include "uvm_seq.sv"
`include "uvm_fifo_agent.sv"
`include "uvm_fifo_env.sv"
`include "uvm_fifo_scoreboard.sv"
`include "uvm_fifo_monitor.sv"
`include "uvm_fifo_driver.sv"
`include "uvm_fifo_sequencer.sv"
`include "async_fifo_interface.sv"
`include "async_fifo_top.sv"
`include "uvm_fifo_test.sv"
`include "uvm_fifo_testone.sv"
module uvm_tb;

  // Parameters
  parameter DATA_SIZE = 8;
  parameter ADDR_SIZE = 4;

  // Interface instantiation
  async_fifo_if vif();

  // DUT instantiation
  async_fifo_top  DUT (vif);
  
  // Clock generation
  initial begin
    vif.wclk = 1'b0;
    //intf.write_enable=1'b1;
    //intf.w_increment = 1'b1;
    //intf.r_increment=1'b1;
    uvm_config_db #(virtual async_fifo_if)::set(null,"*","vif",vif); 
    run_test("uvm_fifo_testone"); 
  end
  
  initial begin
    vif.rclk = 1'b0; 
  end


  always #5 vif.wclk = ~vif.wclk; // 100 MHz
  always #12 vif.rclk = ~vif.rclk; // ~71 MHz (async)
  //always #50 intf.write_enable =~intf.write_enable;
  //always #20 intf.w_increment = ~intf.w_increment;   
  //always #20 intf.r_increment = ~intf.r_increment;
  //environment env;


  
endmodule

