`include "generator.sv"
`ifndef DRIVER_SV
`define DRIVER_SV

class driver;
  int no_of_transactions;
  transaction tx;

  
  virtual async_fifo_if async_fifo_vif; // creating virtual interface handle
  
  mailbox #(transaction)gen2driv; //creating mailbox handle
  

  
  function new(mailbox#(transaction) gen2driv); //constructor
   this.gen2driv = gen2driv; //getting the mailbox handle from the environment 
  endfunction

  task reset();
   $display("reset started");
   async_fifo_vif.wrst_n <=1'b0 ;
   async_fifo_vif.rrst_n <=1'b0 ;
   
   async_fifo_vif.write_data <=8'b0;
   //$display("time%t:wrst_n:%0h, rrst_n:%0h",$time,async_fifo_vif.wrst_n,async_fifo_vif.rrst_n);
   repeat(2) @(posedge async_fifo_vif.wclk);
   $display("DRIVER reset ended"); 
   async_fifo_vif.wrst_n <=1'b1 ;
   repeat(1) @(posedge async_fifo_vif.rclk);
   
   async_fifo_vif.rrst_n <=1'b1 ;
   //@(posedge async_fifo_vif.wclk);
   //@(posedge async_fifo_vif.rclk);
   //$display("time%t:wrst_n:%0h, rrst_n:%0h",$time,async_fifo_vif.wrst_n,async_fifo_vif.rrst_n);
  endtask

  task main();
   $display("driver started");
    forever begin
     
       transaction tx;
       gen2driv.get(tx);
       no_of_transactions++;
       $display("DRIVER TRANSFER: %0d",no_of_transactions);
       async_fifo_vif.write_data <= tx.write_data;
     @(posedge async_fifo_vif.wclk);
     tx.display("DRV"); 
     
    end
   $display("driver ended");
  endtask
  
endclass
`endif