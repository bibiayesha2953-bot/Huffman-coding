module loopback_tb;
  reg clk = 0, rst = 1;
  always #5 clk = ~clk;
  initial begin
    $dumpfile("loopback.vcd");
    $dumpvars(0, loopback_tb);
  end
  reg valid_in = 0, flush = 0;
  reg [7:0] sym = 0;
  wire [15:0] word_out;
  wire valid_out;
  wire [4:0] nbits_out;
  huffman_encoder enc(clk, rst, valid_in, flush, sym, word_out, valid_out, nbits_out);

  reg bit_valid = 0, bit_in = 0;
  wire sym_valid;
  wire [7:0] sym_out;
  huffman_decoder dec(clk, rst, bit_valid, bit_in, sym_valid, sym_out);

  reg [15:0] wmem [0:63];
  reg [4:0]  nmem [0:63];
  integer nw = 0;
  always @(posedge clk)
    if (valid_out) begin
      wmem[nw] = word_out; nmem[nw] = nbits_out; nw = nw + 1;
      $display("packed word=%b  valid bits=%0d", word_out, nbits_out);
    end

  reg [7:0] got [0:255];
  integer ng = 0;
  always @(posedge clk)
    if (sym_valid) begin got[ng] = sym_out; ng = ng + 1; end

  integer i, w, b, errors, total;
  reg [8*7-1:0] text;
  initial begin
    text = "AAAABBC";
    total = 21;
    #12 rst = 0;
    repeat (3) begin
      for (i = 6; i >= 0; i = i - 1) begin
        sym = text[8*i +: 8]; valid_in = 1; #10;
      end
    end
    valid_in = 0;
    #10 flush = 1; #10 flush = 0; #30;
    for (w = 0; w < nw; w = w + 1)
      for (b = 0; b < nmem[w]; b = b + 1) begin
        bit_in = wmem[w][15 - b]; bit_valid = 1; #10;
      end
    bit_valid = 0; #30;
    errors = 0;
    for (i = 0; i < total; i = i + 1)
      if (got[i] != text[8*(6 - (i % 7)) +: 8]) errors = errors + 1;
    $display("decoded %0d symbols, errors = %0d", ng, errors);
    if (ng == total && errors == 0) $display("PASS: decoded text equals original");
    else $display("FAIL");
    $finish;
  end
endmodule