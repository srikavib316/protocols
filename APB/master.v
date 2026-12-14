module master(
  input PCLK,
  input PRESETn,
  input [31:0]PRDATA,
	input PREADY,
     	
	output reg PSEL,
	output reg PENABLE,
  output reg PWRITE,
  output reg [7:0]PADDR,
  output reg [31:0]PWDATA
);
  reg[1:0]state;
  reg transaction;
    	
  parameter [1:0]IDLE=3'b00;
  parameter [1:0]SETUP=3'b01;
  parameter [1:0]ACCESS=3'b10;
  
  always@(posedge PCLK or posedge PRESETn)begin
    if(PRESETn)begin
      state<=IDLE;
      PSEL<=0;
      PENABLE<=0;
      PWRITE<=0;
      transaction<=0;
    end
      else begin
        case(state)
          IDLE:begin
            PSEL<=1;
            PENABLE<=0;
            if(transaction==1)
              PWRITE<=0;
            else begin
              PWRITE<=1;
    					PADDR<=8'h04;
    					PWDATA<=32'h8765;
              state<=SETUP;
            end
            end
            
          SETUP:begin
            PENABLE<=1;
            state<=ACCESS;
          end
            
          ACCESS:begin
            if(PREADY)begin
              if(PWRITE==0)begin
                PSEL<=0;
                PENABLE<=0;
                transaction<=transaction+1;
                state<=IDLE;
              end
              end
            end
            endcase
          end
      end
    endmodule
    	
    	
