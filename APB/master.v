module master(
  input PCLK,
  input PRESETn,
  input transfer,
  input write,
  input [7:0]addr,
  input [31:0]wdata,
  
  output reg [31:0]rdata,
  output reg done,
  
  input PREADY,
  input [31:0]PRDATA,
  output reg PSEL,
  output reg PENABLE,
  output reg PWRITE,
  output reg [7:0]PADDR,
  output reg [31:0]PWDATA
);
  
  reg [1:0]state;
  parameter [1:0] IDLE=2'b00,
                    SETUP=2'b01,
                    ACCESS=2'b10;
  always @(posedge PCLK or negedge PRESETn)begin
    if(!PRESETn)begin
            state<=IDLE;
            PSEL<=0;
            PENABLE<=0;
            PWRITE<=0;
            done<=0;
            PADDR<=0;
            PWDATA<=0;
            rdata<=0;
    end
      else begin
        done<=0;
        case(state)
          IDLE:begin
            if(transfer)begin
              PSEL<=1;
              PWRITE<=write;
              PADDR<=addr;
              PWDATA<=wdata;
              state<=SETUP;
              end
            end
            
          SETUP:begin
            PENABLE<=1;
            state<=ACCESS;
          end
            
          ACCESS:begin
            if(PREADY)begin
              if(!PWRITE)
                rdata<=PRDATA;
              PSEL<=0;
              PENABLE<=0;
              done<=1;
              state<=IDLE;
              end
            end
            
          default:state<=IDLE;
        endcase
          end
      end
    
endmodule
