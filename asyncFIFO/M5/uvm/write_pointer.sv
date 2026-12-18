
//////////////////////////////////////////////////////////
//Filename: write_pointer.sv
//Author: Binsy Rajendran
//Date : 4/22/2025
//Description: Generates 1)an output which indicates whether FIFO output
//                         is full and
//                       2)address to which the data is to be written
//                       3)write pointer which points to the next memory address 
//                         to be written
////////////////////////////////////////////////////////////////////////////////
module write_pointer#(parameter ADDR_SIZE = 4)
            (output logic full,almostfull, 
                    logic [ADDR_SIZE-1:0] write_address, 
                    logic [ADDR_SIZE:0] gray_write_ptr,
             input  logic w_increment,wclk,wrst_n, valid,
                    logic [ADDR_SIZE:0] sync_gray_read_ptr );


logic               wfull;
logic [ADDR_SIZE:0] binary_write_ptr; 
logic [ADDR_SIZE:0] binary_write_next_ptr;
logic [ADDR_SIZE:0] gray_write_next_ptr;
logic[ADDR_SIZE:0] diff;
logic w_almostfull;
 
always_ff@(posedge wclk or negedge wrst_n ) begin
  if(!wrst_n) begin
   binary_write_ptr <= '0;    
   gray_write_ptr <= '0;
   
  end

  else begin
   if(valid)begin
   binary_write_ptr <= binary_write_next_ptr;
   gray_write_ptr <= gray_write_next_ptr;
  end   
 end
 
end


always_comb begin
  
  write_address = binary_write_ptr[ADDR_SIZE-1:0];
  binary_write_next_ptr = binary_write_ptr + (w_increment & ~full); // pointer increment
  gray_write_next_ptr = (binary_write_next_ptr>>1)^binary_write_next_ptr; //binary to gray code conversion    
  
end

assign wfull = (gray_write_next_ptr == {~sync_gray_read_ptr[ADDR_SIZE:ADDR_SIZE-1],sync_gray_read_ptr[ADDR_SIZE-2:0]}); // FIFO is full if condition is satisfied
assign diff =gray_write_next_ptr -sync_gray_read_ptr;

   assign w_almostfull = (5'b01111>diff >= 5'b01101) ?1'b1:1'b0;
 

always_ff@(posedge wclk or negedge wrst_n)begin
  if(!wrst_n) begin
   full <= 1'b0;
   almostfull<=1'b0;
  end
  
  else begin
   full <= wfull;
   almostfull<=w_almostfull ;
  end
end
endmodule : write_pointer