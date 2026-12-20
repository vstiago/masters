#ifndef _DEFINITIONS_H_
#define _DEFINITIONS_H_

#include <math.h>  // M_PI

typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef signed int s32;
typedef unsigned int u32;

typedef struct {
  u32 freq;
  u32 fase;
  int ampl;

  u32 fitness;
} individual;

#define TAU (2.0 * M_PI)
#define WINDOW_SIZE 16

// Precisions with bits
#define P_AMPL 16
#define P_FREQ 30
#define P_FASE 16
#define P_SENO 16
#define P_SINAL 16

#define A_MIN 0x0000 // 0.00
#define A_MAX 0xFFFF // 2.00

#define SAMPLING_FREQUENCY (769.230769)
//#define SAMPLING_FREQUENCY (960.0)

#define START_TIME (-0.532292)

#define F_MIN_REAL (55.0)
#define F_MAX_REAL (65.0)
#define F_MIN                                                                  \
  (int)(8.0 * F_MIN_REAL * ((float)(1 << P_FREQ)) / SAMPLING_FREQUENCY)
#define F_MAX                                                                  \
  (int)(8.0 * F_MAX_REAL * ((float)(1 << P_FREQ)) / SAMPLING_FREQUENCY)

#define P_MIN 0x00
#define P_MAX (1 << P_FASE)

#define N_AMPL (1 << P_AMPL)
#define N_FREQ ((u32)F_MAX - F_MIN)
#define N_FASE (1 << P_FASE)
#define N_SENO (1 << P_SENO)
#define N_SINAL (1 << P_SINAL)

#define DELTA_F ((F_MAX_REAL - F_MIN_REAL) / (N_FREQ))
#define DELTA_A (2.000 / (N_AMPL))
#define DELTA_s (2.000 / (N_SENO))
#define DELTA_P (TAU / (N_FASE))
#define DELTA_S (4.000 / (N_SINAL))

#define GENERATOR_INERTIA_H 3
#define REAL_INERTIA (0.0390 * 4.0)
#define BASIC_INERTIA 1742040 // 0,0390

#define INERCIA_MIN_F (u32)(BASIC_INERTIA / GENERATOR_INERTIA_H)

#define PHASE_A (0)
#define PHASE_B ((int)N_FASE / 3)
#define PHASE_C ((int)2 * N_FASE / 3)

#define PHASE_NUMBER 3
#define POPULATION_NUMBER (PHASE_NUMBER + 1)

#define POPULATION_SIZE (5)
#define GENERATION_NUMBER (5000)

// Convert internal binary to floating point
#define Freq(f) (DELTA_F * (f))
#define Ampl(a) (DELTA_A * (a))
#define Fase(p) (DELTA_P * (p))
#define Seno(s) (DELTA_s * (s))
#define Sinall(S) (DELTA_S * (S))

#define ANGLE_CALC(frequencia, fase)                                           \
  (((frequencia >> (P_FREQ - P_FASE)) + fase) & (N_FASE - 1))
#define SINAL_CALC(iamplitude, senoi)                                          \
  ((iamplitude * senoi) >> (P_AMPL + P_SENO - P_SINAL))

#endif