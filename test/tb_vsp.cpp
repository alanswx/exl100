#include "Vtb_vsp.h"
#include "verilated.h"
int main(int a, char** v){ Verilated::commandArgs(a,v); Vtb_vsp* t=new Vtb_vsp; t->clk=0;
 for(long i=0;i<400000000 && !t->fin;i++){ t->clk=!t->clk; t->eval(); } t->final(); delete t; return 0; }
