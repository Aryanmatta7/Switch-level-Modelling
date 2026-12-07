module pseudonor (x, y, f);
input x, y;
output f;
supply0 gnd;

nmos nx (f, gnd, x);
nmos ny (f, gnd, y);
pullup(f);

//use the same test bench as used for NAND
endmodule