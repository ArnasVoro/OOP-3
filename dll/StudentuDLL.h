#pragma once

#if defined(_WIN32)
    #if defined(STUDENTU_DLL_BUILD)
        #define STUDENTU_DLL_API __declspec(dllexport)
    #else
        #define STUDENTU_DLL_API __declspec(dllimport)
    #endif
#else
    #define STUDENTU_DLL_API __attribute__((visibility("default")))
#endif

#ifdef __cplusplus
extern "C" {
#endif

// Apskaičiuoja galutinį pažymį pagal formulę 0.4 * ND + 0.6 * egzaminas.
STUDENTU_DLL_API double studentu_galutinis_pazymys(double nd_vidurkis, int egzaminas);

// Grąžina naudojamos DLL bibliotekos versiją.
STUDENTU_DLL_API const char* studentu_dll_versija(void);

#ifdef __cplusplus
}
#endif
