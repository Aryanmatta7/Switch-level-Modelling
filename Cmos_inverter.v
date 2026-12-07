module cmosnot (x, f);
input x;
output f;
supply1 Vdd;
supply0 Gnd;

pmos p1 (f, Vdd, x);
nmos n1 (f, Gnd, x);
endmodule