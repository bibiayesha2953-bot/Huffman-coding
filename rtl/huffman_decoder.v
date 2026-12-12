module huffman_decoder(
  input        clk, rst, bit_valid, bit_in,
  output       sym_valid,
  output [7:0] sym_out
);
  canonical_decoder u_dec(.clk(clk), .rst(rst), .bit_valid(bit_valid),
                          .bit_in(bit_in), .sym_valid(sym_valid), .sym_out(sym_out));
endmodule