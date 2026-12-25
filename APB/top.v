module top(
    input PCLK,
    input PRESETn,
    input transfer,
    input write,
    input [7:0] addr,
    input [31:0] wdata,
    output [31:0] rdata,
    output done
);
  
  // APB bus between master and slave
  wire PSEL;
  wire PENABLE;
  wire PWRITE;
  wire PREADY;
  wire [7:0] PADDR;
  wire [31:0] PWDATA;
  wire [31:0] PRDATA;
  
  master m1(
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .transfer(transfer),
    .write(write),
    .addr(addr),
    .wdata(wdata),
    .rdata(rdata),
    .done(done),
    .PREADY(PREADY),
    .PRDATA(PRDATA),
    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),
    .PADDR(PADDR),
    .PWDATA(PWDATA)
  );
  slave s1(
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),
    .PADDR(PADDR),
    .PWDATA(PWDATA),
    .PREADY(PREADY),
    .PRDATA(PRDATA)
  );

endmodule
