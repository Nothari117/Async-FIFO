//////////////////////////////////////////////////////////
//Filename: read_pointer.sv
//Author: Binsy Rajendran
//Date : 4/22/2025
//Description: Generates 1)an output which indicates whether FIFO output
//                         is empty and
//                       2)address from which the data is to be read
//                       3)read pointer which points to the memory address 
//                         being read 
////////////////////////////////////////////////////////////////////////////////
module read_pointer#(parameter ADDR_SIZE = 4)
            (output logic empty, 
                    logic [ADDR_SIZE-1:0] read_address, 
                    logic [ADDR_SIZE:0] gray_read_ptr,
             input  logic r_increment,rclk,rrst_n,
                    logic [ADDR_SIZE:0] sync_gray_write_ptr );


logic               rempty;
logic [ADDR_SIZE:0] binary_read_ptr, 
                    binary_read_next_ptr,
                    gray_read_next_ptr;
 
always_ff@(posedge rclk or negedge rrst_n ) begin
  if(!rrst_n) begin
   binary_read_ptr <= '0;    
   gray_read_ptr <= '0;
   //read_address <= '0;
  end

  else begin
   binary_read_ptr <= binary_read_next_ptr;
   gray_read_ptr <= gray_read_next_ptr;
    
  end
 
end


always_comb begin
  read_address = binary_read_ptr[ADDR_SIZE-1:0]; 
  binary_read_next_ptr = binary_read_ptr + (r_increment & ~empty); // pointer increment
  gray_read_next_ptr = (binary_read_next_ptr>>1)^binary_read_next_ptr; //binary to gray code conversion    
end

assign rempty = (gray_read_next_ptr == sync_gray_write_ptr); // FIFO is empty if condition is satisfied

always_ff@(posedge rclk or negedge rrst_n)begin
  if(!rrst_n) begin
   empty <= 1'b1;
  end
  
  else begin
   empty <= rempty;
  end
end
endmodule : read_pointer
