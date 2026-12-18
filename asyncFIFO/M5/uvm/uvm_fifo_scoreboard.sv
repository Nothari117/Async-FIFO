`ifndef SCB_SV
`define SCB_SV

import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_seq_item.sv"
class uvm_fifo_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(uvm_fifo_scoreboard)
   uvm_seq_item data;
   bit [7:0]mem[0:15];
   
    logic [7:0]comp_value;
   uvm_analysis_imp #(uvm_seq_item ,uvm_fifo_scoreboard)aimport;

  function new(string name="uvm_fifo_scoreboard", uvm_component parent=null);
    super.new(name, parent);
    `uvm_info("SCB_CLASS","Inside Constructor!",UVM_HIGH)
    aimport = new("aimport",this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    //data = uvm_seq_item::type_id::create("data");
 endfunction

 virtual function void write(input uvm_seq_item data);
  `uvm_info(get_type_name(),"Data read from monitor",UVM_NONE)
   if(data.write_enable==1 && data.wrst_n==1)begin
     mem[data.wr_adr] = data.write_data;
      comp_value = mem[data.rd_adr] ;
     if($isunknown(data.read_data))begin
       `uvm_error("ERROR","Read data has x")
     end
     else if(comp_value == data.read_data)begin
         `uvm_info(get_type_name, $sformatf("[MATCHED]: write_data = %0d,read_data=%0d,read_address=%0d",comp_value,data.read_data,data.rd_adr),UVM_LOW);
     end
      else begin
         `uvm_error(get_type_name, $sformatf("[UNMATCHED]: write_data = %0d,read_data=%0d,read_address=%0d",comp_value,data.read_data,data.rd_adr)); 
       end
   end
   
   
  endfunction 


 virtual task run_phase(uvm_phase phase);
   super.run_phase(phase);
   
     
          
   

   
 endtask

endclass

`endif