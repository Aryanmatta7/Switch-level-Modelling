module fa_carry (Cout, Cin, a, b);
input Cin, a, b;
output Cout;

wire t1, t2, t3, t4, t5;

cmosnand N1 (a, b, t1);
cmosnand N2 (a, Cin, t2);
cmosnand N3 (b, Cin, t3);
cmosnand N4 (t1, t2, t4);
cmosnand N5 (t4, t4, t5);
cmosnand N6 (t5, t3, Cout);
endmodule