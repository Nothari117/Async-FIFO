`ifndef ENV_SV
`define ENV_SV
import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_fifo_agent.sv"
`include "uvm_fifo_scoreboard.sv"
`include "uvm_fifo_coverage.sv"
class uvm_fifo_env extends uvm_env;

 `uvm_component_utils(uvm_fifo_env)
  uvm_fifo_agent agnt;
  uvm_fifo_scoreboard sb;
    fifo_coverage cov_m;
  function new(input string name="uvm_fifo_env", uvm_component parent=null);
    super.new(name, parent);
    //`uvm_info("DRIVER_CLASS","Inside Constructor!",UVM_HIGH)
    
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agnt = uvm_fifo_agent::type_id::create("agnt",this);
    sb = uvm_fifo_scoreboard::type_id::create("sb",this);
    cov_m = fifo_coverage::type_id::create("cov_m",this);
 endfunction
 
 function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   //`uvm_info("AGENT CLASS","connect phase",UVM_HIGH)
    agnt.mon.aport.connect(sb.aimport);
    agnt.mon.aport.connect(cov_m.analysis_export);
  endfunction 
  

endclass

`endif