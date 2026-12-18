`ifndef TEST_SV
`define TEST_SV
import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_fifo_agent.sv"
`include "uvm_fifo_env.sv"

class uvm_fifo_test extends uvm_test;
`uvm_component_utils(uvm_fifo_test)
 
 uvm_fifo_env  env_h;
 uvm_fifo_agent agt;

 function new(input string name="uvm_fifo_test", uvm_component parent=null);
    super.new(name, parent);
    //`uvm_info("DRIVER_CLASS","Inside Constructor!",UVM_HIGH)
    
  endfunction 

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env_h = uvm_fifo_env::type_id::create("env_h",this);
    agt = uvm_fifo_agent::type_id::create("agt",this);
    uvm_config_db #(uvm_fifo_agent)::set(this,"*","agent_configuration",agt);
 endfunction

 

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
`endif