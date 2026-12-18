
interface async_fifo_if#(parameter DATA_SIZE = 8, ADDR_SIZE = 4);
logic [DATA_SIZE-1:0]write_data;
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
logic almostfull;
logic[ADDR_SIZE-1:0] wr_adr;
logic [ADDR_SIZE-1:0]rd_adr;
modport master(output read_data, empty, full,almostfull, wr_adr,rd_adr,
               input wclk, rclk, wrst_n, rrst_n, write_enable, w_increment, r_increment,
                     write_data );

endinterface
