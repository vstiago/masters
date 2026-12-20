#include "ga.h"

#include <stdio.h> // sprintf
#include <stdlib.h> // rand
#include <string.h> // memcpy

#include "data.h" // Signal array

individual population[POPULATION_NUMBER][POPULATION_SIZE+1];

/*Initialize both populations with randomic values*/
void ga_initialize(u32 window, u32 f_min, u32 f_max) {
  for (int i = 0; i < POPULATION_NUMBER; i++) {
    for (int j = 0; j <= POPULATION_SIZE; j++) {
      individual *I = &population[i][j];
      I->fitness = 0xffffffff;
    }
  }

  for (int i = 0; i < POPULATION_NUMBER; i++) {
    individual *I = &population[i][0];
    I->fase = ANGLE_CALC((I->freq >> 3), I->fase);
    fitness_evaluation(window, I);
  }

  for (int i = 0; i < POPULATION_NUMBER; i++) {
    for (int j = 1; j <= POPULATION_SIZE; j++) {
      individual *I = &population[i][j];

      I->freq =
          f_min + (int)((f_max - f_min) * ((double)rand() / (RAND_MAX + 1.0)));
      I->ampl = A_MIN + (rand() % (A_MAX - A_MIN));
      I->fase = rand() % N_FASE;

      fitness_evaluation(window, I);
    }
  }
  return;
}

void insert_individual(int p, individual *I) {
  int i = POPULATION_SIZE - 1;
  while (i >= 0 && I->fitness < population[p][i].fitness) {
    memcpy(&population[p][i+1], &population[p][i], sizeof(individual));
    --i;
  }
  if (i < POPULATION_SIZE) {
    memcpy(&population[p][i+1], I, sizeof(individual));    
  }
  return;
}

int phases[3] = {PHASE_A, PHASE_B, PHASE_C};

void fitness_evaluation(u32 window, individual *I) {
  u32 freqs[WINDOW_SIZE];

  freqs[0] = 0;
  freqs[1] = (I->freq) >> 3;
  freqs[2] = (I->freq) >> 2;
  freqs[3] = freqs[2] + freqs[1];
  freqs[4] = (I->freq) >> 1;
  freqs[5] = freqs[4] + freqs[1];
  freqs[6] = freqs[4] + freqs[2];
  freqs[7] = freqs[4] + freqs[3];
  freqs[8] = I->freq;
  freqs[9] = freqs[8] + freqs[1];
  freqs[10] = freqs[8] + freqs[2];
  freqs[11] = freqs[8] + freqs[3];
  freqs[12] = freqs[8] + freqs[4];
  freqs[13] = freqs[8] + freqs[5];
  freqs[14] = freqs[8] + freqs[6];
  freqs[15] = freqs[8] + freqs[7];

  int diff = 0;
  for (int p = 0; p < PHASE_NUMBER; p++) {
    u32 t0 = 0;
    I->fitness = 0;
    for (u32 t = window - WINDOW_SIZE; t < window; t++, t0++) {
      int intsinal = SINAL_CALC(
          I->ampl, sine_i[ANGLE_CALC(freqs[t0], I->fase + phases[p])]);

      I->fitness += Signal[p][t] > intsinal ? Signal[p][t] - intsinal
                                            : intsinal - Signal[p][t];
    }
    diff += I->fitness;
    insert_individual(p, I);
  }

  I->fitness = diff / 3;
  insert_individual(PHASE_NUMBER, I);
}

individual *compare(individual *ia, individual *ib) {
  return ia->fitness * ib->ampl < ib->fitness * ia->ampl ? ia : ib;
}

individual *tournament() {
  int p1 = rand() % POPULATION_NUMBER;
  int p2 = rand() % POPULATION_NUMBER;
  int i1 = rand() % POPULATION_SIZE;
  int i2 = rand() % POPULATION_SIZE;

  individual *ia, *ib;
  ia = &population[p1][i1];
  ib = &population[p2][i2];

  return compare(ia, ib);
}

u32 cross(u32 value1, u32 value2) {
  u32 mean = (value1 / 2) + (value2 / 2);
  int diff = value1 - value2;

  int option = rand() % 5;

  switch (option) {
  case 0:
    return mean - diff;
  case 1:
    return value1;
  case 2:
    return mean;
  case 3:
    return value2;
  default:
    return mean + diff;
  }
}

void crossing(individual *ind_new, individual *ind1, individual *ind2) {
  ind_new->freq = cross(ind1->freq, ind2->freq);
  ind_new->ampl = cross(ind1->ampl, ind2->ampl);
  ind_new->fase = cross(ind1->fase, ind2->fase);
}

u32 mutate(u32 value, u32 min, u32 max) {
  int r = rand();
  if (r % 5 == 0) {
    if (r % 2) {
      value++;
    } else {
      value--;
    }
  }

  if (value > max) {
    value = max;
  } else if (value < min) {
    value = min;
  }

  return value;
}

void mutation(individual *I, u32 f_min, u32 f_max) {
  I->freq = mutate(I->freq, f_min, f_max);
  I->ampl = mutate(I->ampl, A_MIN, A_MAX);
  I->fase = mutate(I->fase, P_MIN, P_MAX);
}

individual* best_individual() {
  individual* ind = &population[0][0];
  
  for (int i = 1; i < POPULATION_NUMBER; i++) {
    ind = compare(ind, &population[i][0]);
  }

  return ind;  
}

individual* best_individual_i(int i) {
  return &population[i][0];
}

void regularization(const individual* ind_best, u32* f_min, u32* f_max) {
  unsigned int inertia = (*f_max - *f_min);
  if (inertia > INERCIA_MIN_F) {
    inertia /= 4;
    if (inertia < INERCIA_MIN_F) {
      inertia = INERCIA_MIN_F;
    }
  }
  *f_max = ind_best->freq + inertia;
  *f_min = ind_best->freq - inertia;
}

void individual_str(individual *I, char *str) {
  sprintf(str, "%f %f %11f %6d", Freq(I->freq), Ampl(I->ampl), Fase(I->fase),
          I->fitness);
}
