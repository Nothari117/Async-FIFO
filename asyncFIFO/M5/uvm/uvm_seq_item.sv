`ifndef SEQ_ITEM_SV
`define SEQ_ITEM_SV
import uvm_pkg::*;

`include "uvm_macros.svh"
class uvm_seq_item extends uvm_sequence_item;
  parameter DATA_SIZE = 8,ADDR_SIZE=4;
  rand bit [DATA_SIZE-1:0] write_data;

  logic [DATA_SIZE-1:0] read_data;
  logic wclk;
  rand logic write_enable;
  rand logic wrst_n;
  rand logic w_increment;
  rand logic r_increment;
  rand logic rclk;
  rand logic rrst_n;
  logic empty;
  logic full;
  logic almostfull;
  logic[ADDR_SIZE-1:0] wr_adr;
  logic [ADDR_SIZE-1:0]rd_adr;

  `uvm_object_utils(uvm_seq_item)
     //`uvm_field_int(wrst_n, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(rrst_n, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(write_data, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(read_data, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(w_increment, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(r_increment, UVM_DEFAULT + UVM_DEC) 
     //`uvm_field_int(write_enable, UVM_DEFAULT + UVM_DEC) 
     //`uvm_field_int(empty, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(full, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(rd_adr, UVM_DEFAULT + UVM_DEC)
     //`uvm_field_int(wr_adr, UVM_DEFAULT + UVM_DEC)  

   

  function new(input string name = "uvm_seq_item");
    super.new(name);
  endfunction

  //function string convert2string();
    //return $sformatf("wr_en=%0b, rd_en=%0b, data_in=%0h, data_out=%0h, full=%0b, empty=%0b",
                    //wr_en, rd_en, data_in, data_out, full, empty);
  //endfunction
endclass
`endif
