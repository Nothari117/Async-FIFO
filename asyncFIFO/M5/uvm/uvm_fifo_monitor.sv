`ifndef MON_SV
`define MON_SV
import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_seq_item.sv"
class uvm_fifo_monitor extends uvm_monitor;
  `uvm_component_utils(uvm_fifo_monitor)


  uvm_seq_item pkt;
  virtual async_fifo_if vif;
  uvm_analysis_port#(uvm_seq_item) aport;

  function new(string name="uvm_fifo_monitor", uvm_component parent=null);
    super.new(name, parent);
    
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    aport = new("aport", this);
    
    if (!uvm_config_db#(virtual async_fifo_if)::get(this, "*", "vif", vif))
      `uvm_fatal(get_type_name(), "Virtual interface not set for monitor")
  endfunction

  task capture();
   #1 forever @(posedge vif.wclk) begin
       if(vif.write_enable==1  && vif.wrst_n==1)begin
         pkt = uvm_seq_item::type_id::create("pkt",this);
         //fork
         begin@(posedge vif.wclk)
         pkt.wrst_n=vif.wrst_n;
         pkt.rrst_n =vif.rrst_n;
         pkt.write_data = vif.write_data;
         pkt.w_increment=vif.w_increment;
         pkt.r_increment=vif.r_increment;
         pkt.write_enable=vif.write_enable;
         pkt.wr_adr = vif.wr_adr;
         pkt.full = vif.full;
         pkt.almostfull = vif.almostfull;
         //@(posedge vif.rclk)
         #1; 
         pkt.rd_adr = vif.rd_adr;
         pkt.read_data = vif.read_data;
         pkt.empty =vif.empty;
          `uvm_info("CAPTURE","Send trans to scoreboard", UVM_LOW);
      
         `uvm_info("MONITOR",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d,write_address=%0d,read_address=%0d,read_data=%0d,full=%0d,almostfull:%0d,empty=%0d",vif.write_data,vif.write_enable,vif.wrst_n,vif.w_increment,vif.r_increment,vif.rrst_n,vif.wr_adr,vif.rd_adr,vif.read_data,vif.full,vif.almostfull,vif.empty),UVM_LOW)
         // `uvm_info("MONITOR",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d,write_address=%0d,read_address=%0d,read_data=%0d,full=%0d,empty=%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n,pkt.wr_adr,pkt.rd_adr,pkt.read_data,pkt.full,pkt.empty),UVM_LOW)
//trans.print(); 
         aport.write(pkt);
         end
        //join_none
      end
   end
endtask

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    capture();
    
  endtask
endclass
`endif

