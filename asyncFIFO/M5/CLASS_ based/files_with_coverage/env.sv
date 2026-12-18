`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor_out.sv"
`include "scoreboard.sv"
class environment;
 generator gen;
 driver driv;
 monitor_out mon;
 scoreboard sco;
 event next; 

  //mailbox handle's
  mailbox #(transaction) gen2driv;
  mailbox #(transaction) mon2sco;
  mailbox #(transaction) mbxref;
 
 

 virtual async_fifo_if async_fifo_vif;


 function new(virtual async_fifo_if async_fifo_vif);
   gen2driv = new();
   mbxref = new();
   mon2sco = new();

   gen = new(gen2driv,mbxref,async_fifo_vif);
   driv = new(gen2driv);
   mon = new(mon2sco);
   sco = new(mon2sco,mbxref);

   this.async_fifo_vif =async_fifo_vif;
   driv.async_fifo_vif = this.async_fifo_vif;
   mon.async_fifo_vif = this.async_fifo_vif;

   gen.sconext = next;
   sco.sconext = next;
   
  endfunction

 task pre_test();
 driv.reset();
 endtask

 task test();
  fork
   gen.main();
   driv.main();
   mon.main();
   sco.main(); 
  join_any
 endtask

 task run;
  pre_test();
  test();
  post_test();
  
  $finish;
 endtask

  task post_test();
   wait(gen.ended.triggered);
   $finish();

  endtask
  
endclass
