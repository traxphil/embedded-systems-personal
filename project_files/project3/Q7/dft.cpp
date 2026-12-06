#include <math.h>
#include "dft.h"
#include "coefficients1024.h"

typedef double IN_TYPE; // Data type for the input signal
typedef double TEMP_TYPE; // Data type for the temporary variables

void dft(DTYPE real_sample[SIZE], DTYPE imag_sample[SIZE], 
         DTYPE real_op[SIZE], DTYPE imag_op[SIZE])
{
  // Write your code here
  int i, j;
  TEMP_TYPE w;
  TEMP_TYPE c, s;
  
  // Temporary arrays to hold the intermediate frequency domain results
  TEMP_TYPE real_temp[SIZE] = {0};
  TEMP_TYPE imag_temp[SIZE] = {0};
  
  // Now: time domain outer loop, freq domain inner loop
  // i is time domain variable
  for (i = 0; i < SIZE; i += 1) {
    // j is freq domain variable
	for (j = 0; j < SIZE; j += 1) {
	  int idx = (i * j) % SIZE;
	  c = cos_coefficients_table[idx];
	  s = sin_coefficients_table[idx];
	  // Now we don't have inner loop carry dependency
	  real_temp[j] += (real_sample[i] * c - imag_sample[i] * s);
	  imag_temp[j] += (real_sample[i] * s + imag_sample[i] * c);
	}
  }
  
  for (i = 0; i < SIZE; i += 1) {
    real_op[i] = real_temp[i];
    imag_op[i] = imag_temp[i];
  }
}

