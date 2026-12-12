module canonical_decoder(
  input            clk,
  input            rst,
  input            bit_valid,
  input            bit_in,
  output reg       sym_valid,
  output reg [7:0] sym_out
);
  reg  [15:0] code;
  reg  [4:0]  len;
  wire [15:0] ncode = {code[14:0], bit_in};
  wire [4:0]  nlen  = len + 1;

  wire [15:0] first, count;
  wire [7:0]  base;
  dec_tables u_tab(.len(nlen), .first(first), .count(count), .base(base));

  wire [15:0] diff  = ncode - first;
  wire        match = (diff < count);
  wire [7:0]  idx   = base + diff[7:0];
  wire [7:0]  rom_sym;
  symbol_rom u_rom(.idx(idx), .sym(rom_sym));

  always @(posedge clk) begin
    if (rst) begin
      code <= 0; len <= 0; sym_valid <= 0; sym_out <= 0;
    end else begin
      sym_valid <= 0;
      if (bit_valid) begin
        if (match) begin
          sym_out <= rom_sym; sym_valid <= 1;
          code <= 0; len <= 0;
        end else begin
          code <= ncode; len <= nlen;
        end
      end
    end
  end
endmodule