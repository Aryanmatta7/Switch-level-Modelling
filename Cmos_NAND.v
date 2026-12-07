module cmosnand (x, y, f);
input x, y;
output f;
supply1 Vdd;
supply0 Gnd;

pmos p1 (f, Vdd, x);
pmos p2 (f, Vdd, y);
nmos n1 (f, a, x);
nmos n2 (a, Gnd, y);
endmodule