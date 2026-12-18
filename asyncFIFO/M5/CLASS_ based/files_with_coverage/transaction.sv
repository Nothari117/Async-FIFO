`ifndef TRANSACTION_SV
`define TRANSACTION_SV
class transaction;
  parameter DATA_SIZE = 8,ADDR_SIZE=4;

  randc bit [DATA_SIZE-1:0] write_data;

  logic [DATA_SIZE-1:0] read_data;
  logic wclk;
  logic write_enable;
  logic wrst_n;
  logic w_increment;
  logic r_increment;
  logic rclk;
  logic rrst_n;
  logic empty;
  logic full;
  logic[ADDR_SIZE-1:0] wr_adr;
  logic [ADDR_SIZE-1:0]rd_adr;
  function void display(input string tag);
   //$display("[%0s]:At time %t: write_data = %0h, write_address=%0h, read_data = %0h , read_address = %0h, empty = %0h,full = %0h" ,tag,$time,write_data, wr_adr, read_data,rd_adr,empty,full);
     $display("[%0s]:At time %t: write_data = %0h " ,tag,$time,write_data);
  endfunction 

endclass

`endif