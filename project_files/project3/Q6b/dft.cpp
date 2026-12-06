#include <math.h>
#include "dft.h"
#include "coefficients1024.h"

#define PI 3.14159265358979323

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
  TEMP_TYPE real_temp[SIZE];
  TEMP_TYPE imag_temp[SIZE];
  
  // Calculate each frequency domain sample iteratively
  // i is freq domain variable
  for (i = 0; i < SIZE; i += 1) {
    real_temp[i] = 0;
    imag_temp[i] = 0;
      
    // (2 * pi * i)/SIZE
	// j is time domain variable
    for (j = 0; j < SIZE; j += 1) {
      // Utilize HLS tool to calculate sine and cosine values
	  int idx = (i * j) % SIZE;
      c = cos_coefficients_table[idx];
      s = sin_coefficients_table[idx];
      // Multiply the current phasor with the appropriate input sample and keep
      // running sum
      real_temp[i] += (real_sample[j] * c - imag_sample[j] * s);
      imag_temp[i] += (real_sample[j] * s + imag_sample[j] * c);
      }
  }
  
  for (i = 0; i < SIZE; i += 1) {
    real_op[i] = real_temp[i];
    imag_op[i] = imag_temp[i];
  }
}

