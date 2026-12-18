import uvm_pkg::*;
`include "uvm_macros.svh"

class report extends uvm_report_server;

   int f;
   function new();
     super.new();
     f = $fopen("uvm_log.txt","w");
     if (f==0)
       `uvm_fatal("F","Unable to open uvm_log file")
   endfunction
   


   virtual function void report( uvm_severity severity,
                                 string name,
                                 string id,
                                 string message,
                                 int verbosity_level,
                                 string filename,
                                 int line,
                                 uvm_report_object client

   
                             );

   string str;
   case(severity)
     UVM_INFO: str = "INFO";
     UVM_WARNING : str = "WARNING";
     UVM_ERROR: str = "ERROR";
     UVM_FATAL : str = "FATAL";
     default: str= "Unknown";

   endcase


   $fdisplay(f,"[%s]%-10s|%20s|%-25s|%s",str,id,name,filename,message);

   endfunction

endclass