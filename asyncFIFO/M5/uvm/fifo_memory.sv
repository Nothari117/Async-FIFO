
//////////////////////////////////////////////////////////
//Filename: fifo_mem.sv
//Author: Binsy Rajendran
//Date : 4/22/2025
//Description: Generates 1)read data from the memory
//                  
//                      
//                       
///////////////////////////////////////////////////////////////////////////



module fifo_memory#(parameter ADDR_SIZE=4, DATA_SIZE = 8,DEPTH= 16)
                     (output logic [DATA_SIZE-1:0] read_data,logic valid,
                      input  logic [DATA_SIZE-1:0] write_data,
                             logic [ADDR_SIZE-1:0] write_address,
                             logic [ADDR_SIZE-1:0] read_address,
                             logic rclk,wclk,rrst_n,write_enable,full,empty,r_increment );
logic first_write;
logic [DATA_SIZE-1:0] memory [0:DEPTH-1];
logic [ADDR_SIZE-1:0] wr_adr;
logic [ADDR_SIZE-1:0] rd_adr;
logic [DATA_SIZE-1:0]prev_write_data;
logic [ADDR_SIZE-1:0] prev_write_address;
assign wr_adr =write_address; 
assign rd_adr =read_address; 

always_ff@(posedge wclk)begin
 if(write_address == '0)begin 
  first_write <= 1'b1;
  prev_write_address<= '0;
  prev_write_data <= '0;
end
end
always_ff@(posedge wclk)begin
 //valid <= '0;
if(write_enable && !full) begin
 if (write_data != prev_write_data && (first_write ||write_address != prev_write_address) ) begin
   $display("time%t :prev_write_data: %0d ,write_data:%0d ,write_address:%0d,prev_write_address: %0d  ",$time, prev_write_data,write_data,write_address,prev_write_address);
   memory[write_address] <= write_data;
   valid <= 1'b1;
   prev_write_data<= write_data;
   prev_write_address <= write_address;
   first_write <= '0;
   $display("write at time%t :previous location : memory[%0d] <= prev data: %0d ",$time, prev_write_address,memory[prev_write_address]); 
    //$monitor(" time%t :current location : memory[%0h] <=  data: %0h ",$time, write_address,memory[write_address]); 
  end
 else valid <= 1'b0;
//$display("write at time%t :current location : memory[%0d] <=  data: %0d ",$time, write_address,memory[write_address]);
end
else valid <= 1'b0; 
$display("write at time%t :current location : memory[%0d] <=  data: %0d ",$time, write_address,memory[write_address]);
end


always_comb begin
 `ifdef BUG
   read_data = memory[read_address]^8'hFF;
  
  `else 
    read_data = memory[read_address];
  `endif
   
 $display("time %t : read:memory[%0d] => %0d ",$time, read_address,read_data);

end
endmodule : fifo_memory