`ifndef SEQUENCER_SV
`define SEQUENCER_SV

import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_seq_item.sv"
class uvm_fifo_sequencer extends uvm_sequencer#(uvm_seq_item );
  `uvm_component_utils(uvm_fifo_sequencer)
  function new(string name= "uvm_fifo_sequencer", uvm_component parent);
    super.new(name, parent);
    `uvm_info("SEQR_CLASS","Inside Constructor!",UVM_HIGH)
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("SEQR_CLASS","Build phase!", UVM_HIGH)
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("SEQR_CLASS","connect phase!", UVM_HIGH)
  endfunction 
endclass
`endif