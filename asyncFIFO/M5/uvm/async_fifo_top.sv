`include "async_fifo_interface.sv"
`include "fifo_memory.sv"
`include "read_pointer.sv"
`include "write_pointer.sv"
`include "synchronizer.sv"
module async_fifo_top#(parameter ADDR_SIZE = 4,DATA_SIZE = 8)
                      (async_fifo_if.master signals);
logic valid;
logic [ADDR_SIZE-1:0] write_address;
logic [ADDR_SIZE-1:0] read_address;
logic [ADDR_SIZE:0] gray_read_ptr;
logic [ADDR_SIZE:0] gray_write_ptr;
logic [ADDR_SIZE:0] sync_gray_write_ptr;
logic [ADDR_SIZE:0] sync_gray_read_ptr;
logic r_empty;
assign signals.empty = r_empty;
assign signals.wr_adr = write_address;
assign  signals.rd_adr= read_address;

fifo_memory memory (.read_data(signals.read_data), .write_data(signals.write_data), .write_address,.read_address, .valid,
                    .wclk(signals.wclk),.rrst_n(signals.rrst_n), .rclk(signals.rclk) ,.write_enable(signals.write_enable), .full(signals.full),.r_increment(signals.r_increment));

read_pointer read_ptr (.empty(r_empty), .read_address,.gray_read_ptr, .r_increment(signals.r_increment), .rclk(signals.rclk),.rrst_n(signals.rrst_n),.sync_gray_write_ptr);

write_pointer write_ptr (.full(signals.full),.almostfull(signals.almostfull),.write_address,.gray_write_ptr,.w_increment(signals.w_increment),.valid ,.wclk(signals.wclk), .wrst_n(signals.wrst_n), .sync_gray_read_ptr );

sync_2ff sync_read (.clk(signals.wclk),.rst_n(signals.wrst_n),.async_in(gray_read_ptr),.sync_out(sync_gray_read_ptr));

sync_2ff sync_write (.clk(signals.rclk),.rst_n(signals.rrst_n),.async_in(gray_write_ptr),.sync_out(sync_gray_write_ptr));
endmodule
