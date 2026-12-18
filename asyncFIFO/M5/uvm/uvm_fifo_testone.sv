import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_fifo_test.sv"
`include "uvm_seq.sv"
`include "uvm_fifo_agent.sv"
`include "uvm_fifo_env.sv"
class uvm_fifo_testone extends uvm_test;
 `uvm_component_utils(uvm_fifo_testone)
  uvm_seq seq;
  uvm_fifo_env  env_h;
  //uvm_fifo_agent agt;
  function new(input string name="uvm_fifo_testone", uvm_component parent=null);
    super.new(name, parent);
    //`uvm_info("DRIVER_CLASS","Inside Constructor!",UVM_HIGH)
    
  endfunction 

 virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env_h = uvm_fifo_env ::type_id::create("env",this);
 endfunction

 virtual task run_phase(uvm_phase phase);
  super.run_phase(phase);
  phase.raise_objection(this);
  seq = uvm_seq ::type_id::create("seq");
  //seq.count = 30;
  repeat(seq.count )begin
   seq.start(env_h.agnt.seqr);
   #20;
  end
  phase.drop_objection(this);
  `uvm_info(get_type_name,"End of test",UVM_LOW)
 endtask 

  virtual function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
 endfunction

 virtual function void report_phase(uvm_phase phase);
  uvm_report_server svr;
  super.report_phase(phase);
  svr = uvm_report_server::get_server();
 endfunction 
endclass