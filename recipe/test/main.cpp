// ThermoFun includes
#include <ThermoFun/ThermoFun.h>
#include <cmath>
#include <iostream>
using namespace ThermoFun;

int main(int argc, char* argv[])
{
    ThermoEngine engine(argc > 1 ? argv[1] : "aq17.json");
    double P = 1e7;  // Pa
    const auto p = engine.thermoPropertiesSubstance(373.15, P, "Ca+2");
    std::cout << "G = " << p.gibbs_energy.val << " J/mol, dG/dT = " << p.gibbs_energy.ddt << " J/(mol K)" << std::endl;
    // dG/dT = -S comes from autodiff: it must not be zero
    if (!std::isfinite(p.gibbs_energy.val) || p.gibbs_energy.ddt == 0.0)
        return 1;
    return 0;
}
