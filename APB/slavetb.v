module slavetb;
reg PCLK; 
reg PRESETn; 
reg PSEL; 
reg PENABLE;
reg PWRITE;
reg [7:0]PADDR;
reg [31:0]PWDATA;
wire PREADY;
wire [31:0]PRDATA;

slave dut(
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

initial PCLK=0;
always #5 PCLK = ~PCLK;

initial begin
    PRESETn=0; 
    PSEL=0; 
    PENABLE=0;
    PWRITE=0; 
    PADDR=0; 
    PWDATA=0;

    #20 PRESETn=1;

    // WRITE
    PSEL=1; 
    PWRITE=1; 
    PADDR=8'h04; 
    PWDATA=32'h12345678;
    #10 PENABLE=1;
    #50 PSEL=0;
    PENABLE=0;

    // READ
    #10 PSEL=1; 
    PWRITE=0;
    #10 PENABLE=1;
    #50 $display("Read data = %h", PRDATA);
    PSEL=0; 
    PENABLE=0;

    #20 $finish;
end

initial begin
    $dumpfile("slave.vcd");
    $dumpvars(0, slavetb);
end

  initial begin
    $monitor("t=%0t rst=%b PSEL=%b PENABLE=%b PWRITE=%b PADDR=%h PWDATA=%h | PREADY=%b PRDATA=%h",
             $time,PRESETn,PSEL,PENABLE,PWRITE,PADDR,PWDATA,PREADY,PRDATA);
end
endmodule
