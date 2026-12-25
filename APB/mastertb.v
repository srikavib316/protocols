`timescale 1ns/1ps
module mastertb;
  reg PCLK;
  reg PRESETn;
  reg transfer;
  reg write;
  reg [7:0]addr;
  reg [31:0]wdata;
  reg PREADY;
  reg [31:0]PRDATA;
  
  wire [31:0]rdata;
  wire done;
  wire PSEL;
  wire PENABLE;
  wire PWRITE;
  wire [7:0]PADDR;
  wire [31:0]PWDATA;
  
  master dut(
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
  
  initial PCLK=0;
  always #5 PCLK=~PCLK;
  
  initial begin
        PRESETn=0;
        transfer=0;
        write=0;
        addr=0;
        wdata=0;
        PREADY=1;
        PRDATA=0;

        #20 PRESETn=1;

        // WRITE
        addr=8'h04;
        wdata=32'h12345678;
        write=1;
        transfer=1;
        #10 transfer=0;
        #30;

        // READ
        addr=8'h04;
        write=0;
        PRDATA=32'h12345678;   // value returned by the slave
        transfer=1;
        #10 transfer=0;
        #30;

        $display("Read data=%h", rdata);
        $finish;
  end
  initial begin
        $monitor("t=%0t rst=%b transfer=%b write=%b addr=%h wdata=%h | PSEL=%b PENABLE=%b PWRITE=%b PADDR=%h PWDATA=%h PREADY=%b PRDATA=%h | rdata=%h done=%b",
                 $time, PRESETn, transfer, write, addr, wdata,PSEL, PENABLE, PWRITE, PADDR, PWDATA, PREADY, PRDATA,rdata, done);
  end
  
  initial begin
    $dumpfile("master.vcd");
    $dumpvars(0, mastertb);
  end
endmodule
