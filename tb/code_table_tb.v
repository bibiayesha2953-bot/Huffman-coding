module code_table_tb;
  reg  [7:0]  sym;
  wire [15:0] code;
  wire [4:0]  len;
  code_table dut(sym, code, len);
  initial begin
    sym = "A"; #10 $display("A  len=%0d  code=%b", len, code);
    sym = "B"; #10 $display("B  len=%0d  code=%b", len, code);
    sym = "C"; #10 $display("C  len=%0d  code=%b", len, code);
    $finish;
  end
endmodule