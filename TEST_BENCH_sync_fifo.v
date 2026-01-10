`include "sync_fifo.v" 

module top ;
    reg  clk_i ;
    reg  rst_i ;
    reg wr_en_i ;
    reg[7:0] wdata_i ;
    reg rd_en_i ;
    wire[7:0] rdata_o ;
    wire full_o ;
    wire empty_o ;
    wire error_o ;

//instantiation of DUT(design under test) 
   fifo dut(clk_i , rst_i , wr_en_i , wdata_i , rd_en_i , rdata_o , full_o , empty_o , error_o ) ;
   //connections by position


   //clk generation 
always begin
  clk_i = 0 ; #5 ;
  clk_i = 1  ; #5 ;
end      

 //if #5 = 5nanosec , Time Period  = 10 ns 

 //rst generation 
  initial begin 
       rst_i = 1 ; // apply rest 
           repeat(2) @ (posedge clk_i ) // repeats 2 times and give time to rest everything to get in a known state  
             rst_i = 0 ; // releasing reset
  end
  //finish logic

  initial begin 
  #500 ;
  $finish() ;
  end


  //scenerio generation for fifo
  initial begin 
//make sure dut i sready to accept /provide data
   @(negedge rst_i) ;
  //write operation 
  @(posedge clk_i ) ;
   wdata_i = $random() ;
   wr_en_i = 1 ;
    @(posedge clk_i) ;
     wdata_i = 0;
    wr_en_i = 0 ;

   //read operation
  @(posedge clk_i ) ;
    rd_en_i = 1 ;
  @(posedge clk_i) ;
    rd_en_i = 0 ;
  end


endmodule
