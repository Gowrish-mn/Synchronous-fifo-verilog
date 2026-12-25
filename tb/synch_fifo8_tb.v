`timescale 1ns/1ps

module synch_fifo8_tb;
reg clk, rst, wr_en, rd_en;
reg [7:0] din;
wire full, empty;
wire [7:0] dout;

synch_fifo8 dut(.clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en), .din(din), .dout(dout), .full(full), .empty(empty));

initial clk = 1'b0;
always #5 clk = ~clk;

initial begin
$monitor("time=%0t | rst=%b wr_en=%b rd_en=%b din=%h | full=%b empty=%b dout=%h", $time, rst, wr_en, rd_en, din, full, empty, dout);
end

initial begin
rst   = 1'b1;
din   = 8'd0;
wr_en = 1'b0;
rd_en = 1'b0;

#12 rst = 1'b0;

@(posedge clk); wr_en = 1'b1; din = 8'h11;
@(posedge clk); wr_en = 1'b1; din = 8'h22;
@(posedge clk); wr_en = 1'b1; din = 8'h33;
@(posedge clk); wr_en = 1'b1; din = 8'h44;
@(posedge clk); wr_en = 1'b1; din = 8'h55;
@(posedge clk); wr_en = 1'b1; din = 8'h66;
@(posedge clk); wr_en = 1'b1; din = 8'h77;
@(posedge clk); wr_en = 1'b1; din = 8'h88;
@(posedge clk); wr_en = 1'b0;

@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b1;
@(posedge clk); rd_en = 1'b0;

@(posedge clk); wr_en = 1'b1; din = 8'h99;
@(posedge clk); wr_en = 1'b1; rd_en = 1'b1; din = 8'hAA;
@(posedge clk); wr_en = 1'b0; rd_en = 1'b0;

@(posedge clk); wr_en = 1'b1; din = 8'h77;
@(posedge clk); wr_en = 1'b1; din = 8'h88;
@(posedge clk); wr_en = 1'b1; din = 8'hFF; // <-- Overflow attempt (FIFO is already full)
@(posedge clk); wr_en = 1'b0;

@(posedge clk); rd_en = 1'b1;              // 8th read (FIFO becomes empty after this)
@(posedge clk); rd_en = 1'b1;              // <-- Underflow attempt (FIFO is already empty)
@(posedge clk); rd_en = 1'b0;

#20 $finish;
end
endmodule
