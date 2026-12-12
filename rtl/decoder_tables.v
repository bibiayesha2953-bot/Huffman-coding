module dec_tables(input [4:0] len, output reg [15:0] first, output reg [15:0] count, output reg [7:0] base);
  always @(*) begin
    case (len)
      5'd1: begin first = 16'd0; count = 16'd1; base = 8'd0; end
      5'd2: begin first = 16'd2; count = 16'd2; base = 8'd1; end
      5'd3: begin first = 16'd8; count = 16'd0; base = 8'd3; end
      5'd4: begin first = 16'd16; count = 16'd0; base = 8'd3; end
      5'd5: begin first = 16'd32; count = 16'd0; base = 8'd3; end
      5'd6: begin first = 16'd64; count = 16'd0; base = 8'd3; end
      5'd7: begin first = 16'd128; count = 16'd0; base = 8'd3; end
      5'd8: begin first = 16'd256; count = 16'd0; base = 8'd3; end
      5'd9: begin first = 16'd512; count = 16'd0; base = 8'd3; end
      5'd10: begin first = 16'd1024; count = 16'd0; base = 8'd3; end
      5'd11: begin first = 16'd2048; count = 16'd0; base = 8'd3; end
      5'd12: begin first = 16'd4096; count = 16'd0; base = 8'd3; end
      5'd13: begin first = 16'd8192; count = 16'd0; base = 8'd3; end
      5'd14: begin first = 16'd16384; count = 16'd0; base = 8'd3; end
      5'd15: begin first = 16'd32768; count = 16'd0; base = 8'd3; end
      5'd16: begin first = 16'd0; count = 16'd0; base = 8'd3; end
      default: begin first = 16'd0; count = 16'd0; base = 8'd0; end
    endcase
  end
endmodule

module symbol_rom(input [7:0] idx, output reg [7:0] sym);
  always @(*) begin
    case (idx)
      8'd0: sym = 8'd65;  // 'A'
      8'd1: sym = 8'd66;  // 'B'
      8'd2: sym = 8'd67;  // 'C'
      default: sym = 8'd0;
    endcase
  end
endmodule
