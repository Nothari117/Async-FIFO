`include "transaction.sv"
`ifndef GENERATOR_SV
`define GENERATOR_SV

class generator;
 virtual async_fifo_if vintf;
 rand transaction tx; //declaring transaction class
 mailbox #(transaction) gen2driv; //declaring mailbox gen to driv
 mailbox #(transaction) mbxref;// send data to scoreboard for comparison
 int tx_count;// number of items to generate
 event sconext; // sense completion of scoreboard work
 event ended; // trigger once requested number of stimuli completed

  function new(mailbox#(transaction) gen2driv ,mailbox #(transaction) mbxref,virtual async_fifo_if vintf  );
  this.gen2driv=gen2driv;
  this.mbxref   = mbxref;   // getting mailbox handle from env
  this.vintf = vintf;
 endfunction
 
 task main();
   //tx=new();
  repeat(tx_count)begin
   
       $display("Generator started");
       tx = new();
       assert (tx.randomize()) else
         $display("[GEN]:Randomization failed"); 
       gen2driv.put(tx);//Data sent to driver 
      mbxref.put(tx); // data sent to scoreboard
      tx.display("GEN");
      @(sconext); //wait till scoreboard completes execution
     
  end
  -> ended; //stop the simulation
 endtask
endclass
`endif
