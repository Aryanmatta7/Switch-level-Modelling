module cmosfa (sum, Cout, a, b, Cin);
output sum, Cout;
input a, b, Cin;

fa_sum f1 (sum, a, b, Cin);
fa_carry f2 (Cout, Cin, a, b);
endmodule