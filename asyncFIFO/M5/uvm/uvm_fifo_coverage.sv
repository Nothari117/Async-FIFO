import uvm_pkg::*;

`include "uvm_macros.svh"
`include "uvm_seq_item.sv"
class fifo_coverage extends uvm_subscriber #(uvm_seq_item);
 `uvm_component_utils(fifo_coverage)

  uvm_seq_item req;
  real cov;

covergroup fifo_in;
 coverpoint req.write_data{
            bins data_low ={[0:25]};
            bins data_mid = {[26:120]};
            bins data_high ={[121:255]};
  }

coverpoint req.wrst_n{
              bins low ={0};
            bins high = {1};
            
}

coverpoint req.rrst_n{
            bins low ={0};
            bins high = {1};      
}

coverpoint req.w_increment{
              bins low ={0};
            bins high = {1};
            
}

coverpoint req.r_increment{
            bins low ={0};
            bins high = {1};      
}

coverpoint req.write_enable{
            bins low ={0};
            bins high = {1};      
}


 coverpoint req.read_data{
            bins data_low ={[0:25]};
            bins data_mid = {[26:120]};
            bins data_high ={[121:255]};
            
  }

coverpoint req.full{
            bins low ={0};
            bins high = {1}; 
}

coverpoint req.almostfull{
            bins low ={0};
            bins high = {1}; 
}

coverpoint req.empty{
            bins low ={0};
            bins high = {1}; 
}
coverpoint req.wr_adr{
            bins low ={[0:5]};
            bins mid = {[6:10]};
            bins high ={[11:15]};
                 
}

endgroup


  function new(input string name = "fifo_coverage",uvm_component parent=null);
    super.new(name,parent);
    req = uvm_seq_item::type_id::create("req");
    fifo_in = new();
    
  endfunction


  virtual function void write(input uvm_seq_item t);
   `uvm_info(get_type_name(),"Reading data from monitor for coverage",UVM_NONE);
    t.print();
    req = t;
    fifo_in.sample();
    
    cov = fifo_in.get_coverage();
    `uvm_info(get_full_name(),$sformatf("coverage is %d",cov),UVM_NONE); 
   endfunction
endclass
