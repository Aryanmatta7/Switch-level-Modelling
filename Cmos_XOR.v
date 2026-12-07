module cmosxor (out, a, b);
output out;
input a, b;
wire t1, t2, t3, t4;

cmosnand N1 (a, a, t1);
cmosnand N2 (b, b, t2);
cmosnand N3 (a, t2, t3);
cmosnand N4 (t1, b, t4);
cmosnand N5 (t3, t4, out);
endmodule
