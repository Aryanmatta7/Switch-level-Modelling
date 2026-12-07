module mux_2to1 (i0, i1, s, out);
input i0, i1, s;
output out;
wire sbar;

not (sbar, s);
cmos cmos_a (out, i0, sbar, s);
cmos cmos_b (out, i1, s, sbar);
endmodule