# Huffman Encoder and Decoder (Verilog)

Design and Implementation of Optimised Huffman Encoder and Decoder.
Mini project, Dept. of Electronics and Communication Engineering,
Sri Taralabalu Jagadguru Institute of Technology, Ranebennur.

## About
A lossless Huffman compressor written in Verilog HDL. The encoder turns each
8-bit symbol into a variable-length code and packs the codes into 16-bit words.
The decoder reads the bits back and recovers the original symbols exactly.

Optimisations used:
- Canonical Huffman codes, so only the code lengths need to be stored
- Look-up table (ROM) encoder: one symbol is encoded per clock cycle
- Length-based canonical decoder that does not walk a tree

## Folder structure
| Folder | Contents |
|---|---|
| `python/` | Reference Huffman program. It builds the codes and writes the Verilog tables and test files |
| `rtl/` | Verilog design: code_table, bit_packer, huffman_encoder, canonical_decoder, huffman_decoder, decoder_tables |
| `tb/` | Testbenches: loopback test (encoder then decoder) |

## How to run (Icarus Verilog)
```
python python\huffman_ref.py
iverilog -o lb.vvp rtl\code_table.v rtl\bit_packer.v rtl\huffman_encoder.v rtl\decoder_tables.v rtl\canonical_decoder.v rtl\huffman_decoder.v tb\loopback_tb.v
vvp lb.vvp
```
Expected: `PASS: decoded text equals original`.
The waveform is saved as `loopback.vcd` and can be opened in VS Code with the Surfer extension.

## Example
Text `AAAABBC` gives codes A=0, B=10, C=11, which is 10 bits instead of 56.

## Tools
Python 3, Icarus Verilog 12, VS Code with Surfer. Planned: Cadence Incisive (functional verification), Genus (synthesis), Innovus (physical design).

## Status
- [x] Python reference model
- [x] Encoder, bit packer and decoder, simulation passing
- [ ] Longer-text tests
- [ ] Basic tree-walking decoder for comparison
- [ ] Cadence Incisive, Genus and Innovus results
- [ ] Final report

## Team
Bi Bi Ayesha, Pooja D, Sadiya Haleema M, Nishita D Guddad