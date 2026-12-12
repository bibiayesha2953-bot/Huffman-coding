module code_table(input [7:0] sym, output reg [15:0] code, output reg [4:0] len);
  always @(*) begin
    case (sym)
      8'd65: begin code = 16'b0000000000000000; len = 5'd1; end  // 'A'
      8'd66: begin code = 16'b0000000000000010; len = 5'd2; end  // 'B'
      8'd67: begin code = 16'b0000000000000011; len = 5'd2; end  // 'C'
      default: begin code = 16'd0; len = 5'd0; end
    endcase
  end
endmodule
