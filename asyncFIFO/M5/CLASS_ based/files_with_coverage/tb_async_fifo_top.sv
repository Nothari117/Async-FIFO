`timescale 1ns / 1ns
`include "env.sv"
module tb_async_fifo_top;

  // Parameters
  parameter DATA_SIZE = 8;
  parameter ADDR_SIZE = 4;

  // Interface instantiation
  async_fifo_if intf();

  // DUT instantiation
  async_fifo_top  DUT (intf);
  
  // Clock generation
  initial begin
    intf.wclk = 1'b0;
    intf.write_enable=1'b1;
    intf.w_increment = 1'b1;
    intf.r_increment=1'b1;  
  end
  
  initial begin
    intf.rclk = 1'b0; 
  end


  always #5 intf.wclk = ~intf.wclk; // 100 MHz
  always #12 intf.rclk = ~intf.rclk; // ~71 MHz (async)
  always #50 intf.write_enable =~intf.write_enable;
  always #20 intf.w_increment = ~intf.w_increment;   
  always #20 intf.r_increment = ~intf.r_increment;
  environment env;


 initial begin
 env = new(intf);
 env.gen.tx_count =30;
 env.run();
 end

 
endmodule

