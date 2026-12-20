#include "data.h"
#include "ga.h" // best_individual_i

#include <stdio.h> 
#include <stdlib.h> // malloc, free
#include <string.h> // strncmp
#include <time.h>

float sine_f[N_SENO];
float signal_f[N_SINAL];

int sine_i[N_FASE];
int *(Signal[3]);

/* Fill a array with the float values referentiated by it discrete index. */
void discretize(float *array, float ini, int tam, float delta) {
  for (int i = 0; i < tam; i++, ini += delta) {
    array[i] = ini;
  }
  return;
}

/* Return a index by with the best aproximation from the float value*/
int ind(float *array, float value, int size, float range) {
  int index = size * (value - array[0]) / range;

  if (index) {
    index--;
  }
  if (index) {
    index--;
  }
  float diff = range;
  float current_diff =
      (array[index] > value ? array[index] - value : value - array[index]);

  while (diff > current_diff) {
    diff = current_diff;
    index++;
    current_diff =
        (array[index] > value ? array[index] - value : value - array[index]);
  }

  return --index;
}

/* Fill a array with sines values */
void fills_sine_i() {
  for (int i = 0; i < N_FASE; i++) {
    sine_i[i] = ind(sine_f, sin(TAU * ((float)i) / (float)N_FASE), N_FASE, 2) -
                (N_SENO >> 1);
  }
  return;
}

/* Read altera memory file (.mif) */
int *readmif(char *filename, int *size) {
  FILE *fp = fopen(filename, "rt");
  if (fp == NULL) {
    printf("Failed to open file: %s\n", filename);
    return NULL;
  }
  printf("Opening file: %s\n", filename);

  char s[50];

  char* r = fgets(s, 50, fp); // WIDTH - read and ignore
  if (r == NULL) {
    printf("Failed to read WIDTH.\n");
    fclose(fp);
    return NULL;
  }
  r = fgets(s, 50, fp); // DEPTH
  if (r == NULL) {
    printf("Failed to read DEPTH.\n");
    fclose(fp);
    return NULL;
  }

  *size = atoi(&s[6]);
  int *array = (int *)malloc(sizeof(int) * (*size));
  if (array == NULL) {
    printf("Failed to allocate memory.\n");
    fclose(fp);
    return NULL;
  }

  int i, aux;
  do {
    r = fgets(s, 50, fp);
    if (r == NULL) {
      printf("Failed to read file.\n");
      fclose(fp);
      return NULL;
    }
  } while (strncmp(s, "CONTENT", 7));

  while (strncmp(s, "END", 3)) {
    r = fgets(s, 50, fp);
    if (strlen(s) > 1 && r != NULL) {
      sscanf(s, "%d : %d", &i, &aux);
      array[i] = aux;
    }
  }
  fclose(fp);
  return array;
}

int data_setup(int argc, char *argv[], FILE** fpp) {
  if (argc < 4) {
    printf(
        "No enough parameters. Usage:\n%s sinalA.mif sinalB.mif sinalC.mif\n",
        argv[0]);
    return -1;
  }

  int window_number;
  Signal[0] = readmif(argv[1], &window_number);
  Signal[1] = readmif(argv[2], &window_number);
  Signal[2] = readmif(argv[3], &window_number);
  
  if (Signal[0] == NULL || Signal[1] == NULL || Signal[2] == NULL) {
    return -1;
  }

  char output_file[1000];

  sprintf(output_file, "%s.resp.txt", argv[1]);
  *fpp = fopen(output_file, "wt");
  if (*fpp == NULL) {
    printf("Failed to generate file: %s\n", output_file);
    return -1;
  }
  printf("Creating file: %s\n", output_file);

  discretize(sine_f, -1, N_SENO, DELTA_s);
  discretize(signal_f, -1, N_SINAL, DELTA_S);

  fills_sine_i();

  srand(time(NULL));
  printf("GA data setup. %d windows. Signal time: %f\n", window_number,
         (float)window_number / SAMPLING_FREQUENCY);
  return window_number;
}

void save_result(FILE* fp, u32 window, individual *ind, u32 f_min, u32 f_max) {
  char str[100];
  individual_str(ind, str);
  fprintf(fp, "%4f %s ", window / SAMPLING_FREQUENCY + START_TIME, str);

  for (int i = 0; i < POPULATION_NUMBER; i++) {
    individual_str(best_individual_i(i), str);
    fprintf(fp, " %s ", str);
  }

  fprintf(fp, " %f %f\n", Freq(f_min), Freq(f_max));
}

void data_finish() {
  free(Signal[0]);
  free(Signal[1]);
  free(Signal[2]);
}