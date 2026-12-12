// Joins variable-length codes into 16-bit words
module bit_packer(
  input             clk,
  input             rst,
  input             valid_in,
  input      [15:0] code,
  input      [4:0]  len,
  input             flush,
  output reg [15:0] word_out,
  output reg        valid_out,
  output reg [4:0]  nbits_out
);
  reg [31:0] acc;
  reg [4:0]  cnt;
  reg [31:0] nb;
  reg [5:0]  nc;

  always @(posedge clk) begin
    if (rst) begin
      acc <= 0; cnt <= 0; word_out <= 0; valid_out <= 0; nbits_out <= 0;
    end else begin
      valid_out <= 0;
      if (valid_in) begin
        nb = (acc << len) | code;
        nc = cnt + len;
        if (nc >= 16) begin
          word_out  <= nb >> (nc - 16);
          valid_out <= 1;
          nbits_out <= 16;
          cnt       <= nc - 16;
          acc       <= nb & ((32'd1 << (nc - 16)) - 1);
        end else begin
          cnt <= nc[4:0];
          acc <= nb;
        end
      end else if (flush && cnt != 0) begin
        word_out  <= acc << (16 - cnt);
        valid_out <= 1;
        nbits_out <= cnt;
        cnt <= 0;
        acc <= 0;
      end
    end
  end
endmodule