#include "Vtb_sistema.h"
#include "verilated.h"
#include <cstdlib>
#include <cstring>
int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    long nmax = 5200000, ncuadro = 5000000;
    for (int i = 1; i < argc; i++) {
        if (!strncmp(argv[i], "+N=", 3)) nmax = atol(argv[i] + 3);
        if (!strncmp(argv[i], "+CUADRO=", 8)) ncuadro = atol(argv[i] + 8);
    }
    Vtb_sistema* top = new Vtb_sistema;
    top->nmax_i = nmax; top->ncuadro_i = ncuadro; top->clk = 0;
    while (!top->fin_o && !Verilated::gotFinish()) { top->clk = !top->clk; top->eval(); }
    top->final(); delete top; return 0;
}
