`ifndef SEQUENCE_SV
`define SEQUENCE_SV
import uvm_pkg::*;
`include "uvm_macros.svh"
`include "uvm_seq_item.sv"
class uvm_seq extends uvm_sequence;
  `uvm_object_utils(uvm_seq)
  int count=10;
int i;
//instantiate packet handle
   uvm_seq_item pkt;

//standard uvm constructor
  function new(string name = "uvm_seq");
    super.new(name);
    `uvm_info("PKT_SEQ","Inside Constructor!",UVM_HIGH)
  endfunction

  virtual task body();
   pkt =uvm_seq_item::type_id::create("uvm_seq_item"); 
   //repeat(1)begin
     start_item(pkt);
       //void'(pkt.randomize());
        assert(pkt.randomize() with {pkt.wrst_n=='0;pkt.rrst_n=='0;pkt.w_increment == '0;pkt.r_increment=='0;pkt.write_enable=='0;} )else
          `uvm_error("WRITE SEQ","Randomization failed")
       `uvm_info("SEQUENCE",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n),UVM_LOW)
     finish_item(pkt);
   //end
   
   //repeat(1)begin
     start_item(pkt);
       //void'(pkt.randomize());
        assert(pkt.randomize() with {pkt.wrst_n=='1;pkt.write_enable=='0;pkt.rrst_n=='1;pkt.w_increment=='0;pkt.r_increment=='0;} )else
       `uvm_error("WRITE SEQ","Randomization failed")
       `uvm_info("SEQUENCE",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n),UVM_LOW)
     finish_item(pkt);
   //end

   //repeat(1)begin
     start_item(pkt);
       //void'(pkt.randomize());
        assert(pkt.randomize() with {pkt.wrst_n=='1;pkt.w_increment=='0;pkt.write_enable=='1;pkt.rrst_n=='1;pkt.r_increment=='0;} )else
       `uvm_error("WRITE SEQ","Randomization failed")
       `uvm_info("SEQUENCE",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n),UVM_LOW)
     finish_item(pkt);
   //end

   
   
//create the uvm factory object for the packet
  for(i=0;i<count;i++)begin  
    pkt =uvm_seq_item::type_id::create("uvm_seq_item"); 
    
    
     start_item(pkt);
       //void'(pkt.randomize());
        assert(pkt.randomize() with {pkt.wrst_n=='1;pkt.w_increment=='1;pkt.write_enable=='1;pkt.rrst_n=='1;pkt.r_increment=='0;} )else
       `uvm_error("WRITE SEQ","Randomization failed")
       `uvm_info("SEQUENCE",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n),UVM_LOW)
     finish_item(pkt);
     #15ns;
   end
    for(i=0;i<count;i++)begin  
    pkt =uvm_seq_item::type_id::create("uvm_seq_item"); 
    

     start_item(pkt);
       //void'(pkt.randomize());
        assert(pkt.randomize() with {pkt.wrst_n=='1;pkt.w_increment=='1;pkt.write_enable=='1;pkt.rrst_n=='1;pkt.r_increment=='1;} )else
       `uvm_error("WRITE SEQ","Randomization failed")
       `uvm_info("SEQUENCE",$sformatf("Inputs: write_data: %0d,write_enable:%0d,wrst_n: %0d,w_increment:%0d,r_increment:%0d,rrst_n=:%0d",pkt.write_data,pkt.write_enable,pkt.wrst_n,pkt.w_increment,pkt.r_increment,pkt.rrst_n),UVM_LOW)
     finish_item(pkt);
      #15ns;
   
    

    
      
      
    end
  endtask
endclass
`endif