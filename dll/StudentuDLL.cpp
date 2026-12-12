#include "StudentuDLL.h"

extern "C" double studentu_galutinis_pazymys(double nd_vidurkis, int egzaminas)
{
    return 0.4 * nd_vidurkis + 0.6 * egzaminas;
}

extern "C" const char* studentu_dll_versija(void)
{
    return "3.0";
}
