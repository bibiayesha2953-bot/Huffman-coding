module huffman_encoder_tb;
  reg clk = 0, rst = 1, valid_in = 0, flush = 0;
  reg [7:0] sym = 0;
  wire [15:0] word_out;
  wire valid_out;
  wire [4:0] nbits_out;
  huffman_encoder dut(clk, rst, valid_in, flush, sym, word_out, valid_out, nbits_out);
  always #5 clk = ~clk;
  always @(posedge clk)
    if (valid_out) $display("word=%b  valid bits=%0d", word_out, nbits_out);
  integer i;
  reg [8*7-1:0] text;
  initial begin
    text = "AAAABBC";
    #12 rst = 0;
    repeat (3) begin
      for (i = 6; i >= 0; i = i - 1) begin
        sym = text[8*i +: 8];
        valid_in = 1;
        #10;
      end
    end
    valid_in = 0;
    #10 flush = 1;
    #10 flush = 0;
    #30 $finish;
  end
endmodule