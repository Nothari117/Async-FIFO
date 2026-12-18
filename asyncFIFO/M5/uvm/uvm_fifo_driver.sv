`ifndef DRIV_SV
`define DRIV_SV

import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_seq_item.sv"

class uvm_fifo_driver extends uvm_driver#(uvm_seq_item);
  
  `uvm_component_utils(uvm_fifo_driver)

  virtual async_fifo_if vif;
  uvm_seq_item pkt;  
  function new(string name="uvm_fifo_driver", uvm_component parent);
    super.new(name, parent);
    `uvm_info("DRIVER_CLASS","Inside Constructor!",UVM_HIGH)
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("DRIVER_CLASS","Build phase!", UVM_HIGH)
    
    if (!(uvm_config_db#(virtual async_fifo_if)::get(this, "*", "vif", vif))) begin
      `uvm_error("DRIVERCLASS", "Virtual interface not set for driver")
    end
  endfunction

  task drive(uvm_seq_item pkt);
    
    
      
       @(posedge vif.wclk);
      // Drive inputs to DUT
      vif.write_enable <= pkt.write_enable;
      vif.write_data <= pkt.write_data;
      vif.r_increment <= pkt.r_increment;
      vif.w_increment <= pkt.w_increment;
      vif.wrst_n <= pkt.wrst_n;
      vif.rrst_n <= pkt.rrst_n;
     `uvm_info("DRIVE_TASK","Sent transaction to DUT",UVM_LOW);
      `uvm_info("DRIVER",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d,write_address=%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n,vif.wr_adr),UVM_LOW)
      //req.print();
      // Wait for one clock cycle for DUT outputs to update
      

      // Notify sequencer item is done
      
      @(posedge vif.wclk);

      
    
  endtask

   virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
    pkt = uvm_seq_item::type_id::create("pkt");
    seq_item_port.get_next_item(pkt);
    drive(pkt);
    seq_item_port.item_done();
    end
   endtask

endclass
`endif