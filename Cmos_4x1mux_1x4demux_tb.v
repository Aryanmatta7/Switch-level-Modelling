module mux_4x1_test;
// module mux_4x1 (i0, i1, i2, i3, s0, s1, out);
reg i0, i1, i2,i3, s0, s1;
wire out;
integer k;

mux_4x1 dut (i0, i1, i2, i3, s0, s1, out);

initial 
begin
    for (k = 0; k < 64; k=k+1) 
    begin
        #5 {s0, s1, i0, i1, i2, i3} = k;
        #1 $display("Sel: %2b, In: %4b, Out: %b", {s0, s1}, {i0, i1, i2, i3}, out);
    end
end
endmodule