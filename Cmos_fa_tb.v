module cmosfa_test;
 reg a, b, Cin;
 wire sum, Cout;
 integer k;

 cmosfa dut (sum, Cout, a, b, Cin);

 initial 
 begin
    for (k = 0; k < 8; k=k+1)
    begin
        #5 {a, b, Cin} = k;       
        #1 $display ("Inputs: %3b, Sum: %b, Carry: %b", {a, b, Cin}, sum, Cout);
    end
 end
 endmodule
