module fa_sum (sum, a, b, Cin);
output sum;
input a, b, Cin;
wire t1;

cmosxor X1 (t1, a, b);
cmosxor X2 (sum, t1, Cin);
endmodule