`include "transaction.sv"


class scoreboard;
 transaction tx;
 transaction tref;
 mailbox #(transaction) gen2driv;
 mailbox #(transaction) mbxref;
 event sconext;

 function new(mailbox #(transaction) gen2driv,mailbox #(transaction) mbxref);
  this.gen2driv = gen2driv;
  this.mbxref  = mbxref;
 endfunction

 

 task main();
  
  forever begin
     
     gen2driv.get(tx);
     mbxref.get(tref);
     //tx.display("SCO");
     $display("[SCO]:At time%t: read_data = %0h , read_address = %0h, empty = %0h,full = %0h" ,$time, tx.read_data,tx.rd_adr,tx.empty,tx.full);
     $display("[REF]: write_data = %0h,write_address = %0h,read_address=%0h,  read_data = %0h , empty = %0h,full = %0h" ,tref.write_data,tx.wr_adr,tx.rd_adr, tx.read_data,tx.empty,tx.full);
     //if(tref.write_data == tx.read_data )
       //$display("SCO: DATA MATCHED");
     //else $display("SCO: DATA MISMATCHED"); 
     -> sconext;
    
  end
 endtask

 
endclass
