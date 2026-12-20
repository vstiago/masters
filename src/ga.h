#ifndef _GA_H_
#define _GA_H_

#include "definitions.h"

void ga_initialize(u32 window, u32 f_min, u32 f_max);

individual *tournament();

void crossing(individual *ind_new, individual *ind1, individual *ind2);

void mutation(individual *I, u32 f_min, u32 f_max);

void fitness_evaluation(u32 window, individual *I);

individual* best_individual();
individual* best_individual_i(int i);

void regularization(const individual* ind_best, u32* f_min, u32* f_max);

void individual_str(individual *I, char *str);

#endif