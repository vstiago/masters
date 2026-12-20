#include "definitions.h"
#include "ga.h"
#include "data.h"

#include <stdio.h>
#include <string.h> // memcpy
#include <time.h> // CLOCKS_PER_SEC

int main(int argc, char *argv[]) {
  FILE* fp;
  int window_last = data_setup(argc, argv, &fp);
  if (fp == NULL) {
    return -1;
  }

  u32 f_min = F_MIN;
  u32 f_max = F_MAX;

  int t1 = clock();
  for (int window = WINDOW_SIZE; window < window_last; window++) {
    if ((window % 50) == 0) {
      printf("window: %d\n", window);
    }
    ga_initialize(window, f_min, f_max);

    for (int i = 1; i < POPULATION_SIZE * GENERATION_NUMBER; i++) {
      individual ind_new;

      individual *ind1 = tournament();
      individual *ind2 = tournament();
      crossing(&ind_new, ind1, ind2);
      mutation(&ind_new, f_min, f_max);

      fitness_evaluation(window, &ind_new);
    }

    individual *ind = best_individual();
    save_result(fp, window, ind, f_min, f_max);
    regularization(ind, &f_min, &f_max);
  }
  int t2 = clock();
  printf("Execution time: %8.6f seconds\n",
         (float)((t2 - t1)) / CLOCKS_PER_SEC);

  data_finish();
  fclose(fp);
  return 0;
}
