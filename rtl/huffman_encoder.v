module huffman_encoder(
  input         clk, rst, valid_in, flush,
  input  [7:0]  sym,
  output [15:0] word_out,
  output        valid_out,
  output [4:0]  nbits_out
);
  wire [15:0] code;
  wire [4:0]  len;
  code_table u_table(.sym(sym), .code(code), .len(len));
  bit_packer u_pack(.clk(clk), .rst(rst), .valid_in(valid_in),
                    .code(code), .len(len), .flush(flush),
                    .word_out(word_out), .valid_out(valid_out),
                    .nbits_out(nbits_out));
endmodule