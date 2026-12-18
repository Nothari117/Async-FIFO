`include "transaction.sv"

class monitor_out;
 
 virtual async_fifo_if async_fifo_vif;
 mailbox #(transaction) gen2driv;
 transaction tx;
 int count = 20;
 function new(mailbox #(transaction) gen2driv);
  this.gen2driv = gen2driv;
 endfunction
 
 task main();
  $display("monitor started");
  forever begin
     tx = new();
    @(posedge async_fifo_vif.wclk);
        
       tx.wr_adr <= async_fifo_vif.wr_adr;
       tx.rd_adr <= async_fifo_vif.rd_adr;
       tx.read_data <= async_fifo_vif.read_data;
       tx.empty <=async_fifo_vif.empty;
       tx.full <= async_fifo_vif.full; 
     @(posedge async_fifo_vif.rclk);
      //tx.wr_adr = async_fifo_vif.wr_adr;
      //tx.rd_adr = async_fifo_vif.rd_adr;
      //tx.read_data = async_fifo_vif.read_data;
      //tx.read_data <= async_fifo_vif.read_data;
       //tx.rd_adr <= async_fifo_vif.rd_adr;
      //tx.empty <=async_fifo_vif.empty;
      //tx.full <= async_fifo_vif.full; 
      gen2driv.put(tx);
      //tx.display("MON"); 
      $display("[MON]:At time%t: read_data = %0h , read_address = %0h, empty = %0h,full = %0h" ,$time, tx.read_data,tx.rd_adr,tx.empty,tx.full);
  end
  $display("monitor finished");
 endtask
endclass
