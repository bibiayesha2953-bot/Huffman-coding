import heapq
from collections import Counter

def code_lengths(text):
    freq = Counter(text)
    if len(freq) == 1:
        return {s: 1 for s in freq}
    heap = [(f, i, [s]) for i, (s, f) in enumerate(freq.items())]
    heapq.heapify(heap)
    length = {s: 0 for s in freq}
    n = len(heap)
    while len(heap) > 1:
        f1, _, a = heapq.heappop(heap)
        f2, _, b = heapq.heappop(heap)
        for s in a + b:
            length[s] += 1
        heapq.heappush(heap, (f1 + f2, n, a + b))
        n += 1
    return length

def canonical_codes(length):
    code, prev, codes = 0, 0, {}
    for s, l in sorted(length.items(), key=lambda x: (x[1], x[0])):
        code <<= (l - prev)
        codes[s] = format(code, '0{}b'.format(l))
        code += 1
        prev = l
    return codes

def encode(text, codes):
    return ''.join(codes[c] for c in text)

def decode(bits, codes):
    rev = {v: k for k, v in codes.items()}
    out, cur = [], ''
    for b in bits:
        cur += b
        if cur in rev:
            out.append(rev[cur])
            cur = ''
    return ''.join(out)

text = "AAAABBC"
codes = canonical_codes(code_lengths(text))
bits = encode(text, codes)
print(codes)
print(bits, len(bits), "bits vs", len(text) * 8)
decoded = decode(bits, codes)

print("Decoded output:", decoded)

assert decoded == text
print("decode OK")
# ---- write the Verilog code table ----
lines = ["module code_table(input [7:0] sym, output reg [15:0] code, output reg [4:0] len);",
         "  always @(*) begin",
         "    case (sym)"]
for s in sorted(codes):
    c = codes[s]
    lines.append("      8'd%d: begin code = 16'b%s; len = 5'd%d; end  // %r"
                 % (ord(s), c.zfill(16), len(c), s))
lines += ["      default: begin code = 16'd0; len = 5'd0; end",
          "    endcase", "  end", "endmodule"]
open("rtl/code_table.v", "w").write("\n".join(lines) + "\n")
print("code_table.v written")
# ---- write the decoder tables ----
order = sorted(codes, key=lambda s: (len(codes[s]), s))
count = [0] * 17
for s in order:
    count[len(codes[s])] += 1
first, base, code_v, idx = [0] * 17, [0] * 17, 0, 0
for L in range(1, 17):
    first[L] = code_v
    base[L] = idx
    code_v = (code_v + count[L]) << 1
    idx += count[L]
v = ["module dec_tables(input [4:0] len, output reg [15:0] first, output reg [15:0] count, output reg [7:0] base);",
     "  always @(*) begin", "    case (len)"]
for L in range(1, 17):
    v.append("      5'd%d: begin first = 16'd%d; count = 16'd%d; base = 8'd%d; end" % (L, first[L] & 0xFFFF, count[L], base[L]))
v += ["      default: begin first = 16'd0; count = 16'd0; base = 8'd0; end", "    endcase", "  end", "endmodule", "",
      "module symbol_rom(input [7:0] idx, output reg [7:0] sym);",
      "  always @(*) begin", "    case (idx)"]
for i, s in enumerate(order):
    v.append("      8'd%d: sym = 8'd%d;  // %r" % (i, ord(s), s))
v += ["      default: sym = 8'd0;", "    endcase", "  end", "endmodule"]
open("rtl/decoder_tables.v", "w").write("\n".join(v) + "\n")
print("decoder_tables.v written")