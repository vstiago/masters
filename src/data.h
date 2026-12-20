#ifndef _DATA_H_
#define _DATA_H_

#include <stdio.h>

#include "definitions.h"

int data_setup(int argc, char *argv[], FILE** fpp);

void save_result(FILE* fp, u32 window, individual *ind, u32 f_min, u32 f_max);

void data_finish();

// Used by ga.c
extern int sine_i[N_FASE];
extern int *(Signal[3]);

#endif
