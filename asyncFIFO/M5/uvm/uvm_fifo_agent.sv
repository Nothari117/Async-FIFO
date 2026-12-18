`ifndef AGENT_SV
`define AGENT_SV
import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_fifo_driver.sv"
`include "uvm_fifo_monitor.sv"
`include "uvm_fifo_sequencer.sv"
class uvm_fifo_agent extends uvm_agent;

 `uvm_component_utils(uvm_fifo_agent)
  uvm_fifo_driver drv;
  uvm_fifo_monitor mon;
  uvm_fifo_sequencer seqr;

  function new(string name="uvm_fifo_agent",uvm_component parent);
   super.new(name,parent);
   `uvm_info("AGENT CLASS","Inside constructor",UVM_HIGH)
  endfunction

  function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   `uvm_info("AGENT CLASS","Build phase",UVM_HIGH)
    drv = uvm_fifo_driver::type_id::create("drv",this);
    mon = uvm_fifo_monitor::type_id::create("mon",this);
    seqr = uvm_fifo_sequencer::type_id::create("seqr",this);
  endfunction

  function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   `uvm_info("AGENT CLASS","connect phase",UVM_HIGH)
    drv.seq_item_port.connect(seqr.seq_item_export);
  endfunction

  task run_phase(uvm_phase phase);
   super.run_phase(phase);
  endtask
endclass
`endif