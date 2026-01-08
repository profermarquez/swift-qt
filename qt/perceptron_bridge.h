#pragma once

#ifdef __cplusplus
extern "C" {
#endif

#ifdef _WIN32
__declspec(dllimport)
#endif
double predict_gate(double x1, double x2, int gate);

#ifdef __cplusplus
}
#endif
