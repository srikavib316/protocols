module tb;
  reg PCLK;
  reg PRESETn;
  reg transfer;
  reg write;
  reg [7:0] addr;
  reg [31:0] wdata;
  wire [31:0] rdata;
  wire done;
  
  top dut(
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .transfer(transfer),
    .write(write),
    .addr(addr),
    .wdata(wdata),
    .rdata(rdata),
    .done(done)
  );
  
  initial PCLK = 0;
  always #5 PCLK = ~PCLK;
  
  initial begin
    PRESETn=0;
    transfer=0;
    write=0;
    addr=0;
    wdata=0;
    
    #20 PRESETn=1;
    
    // WRITE
    write=1;
    addr=8'h04;
    wdata=32'h12345678;
    transfer=1;
    #10 transfer=0;
    @(posedge done);
    @(negedge PCLK);
    
    // READ
    write=0;
    transfer=1;
    #10 transfer=0;
    @(posedge done);
    $display("Read data=%h", rdata);
    #20 $finish;
    end
    
  initial begin
        $monitor("t=%0t rst=%b transfer=%b write=%b addr=%h wdata=%h | PSEL=%b PENABLE=%b PWRITE=%b PREADY=%b PRDATA=%h | rdata=%h done=%b",
                 $time, PRESETn, transfer, write, addr, wdata,dut.PSEL, dut.PENABLE, dut.PWRITE, dut.PREADY, dut.PRDATA, rdata, done);
  end
    
  initial begin
    $dumpfile("top.vcd");
    $dumpvars(0, tb);
  end
endmodule
