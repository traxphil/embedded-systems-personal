#include "dft.h"
#include "coefficients32_2D.h"

typedef double TEMP_TYPE; // Data type for the temporary variables

void dft(DTYPE real_sample[SIZE], DTYPE imag_sample[SIZE])
{
  int i, j;
  TEMP_TYPE c, s;

  // Temporary arrays to hold the intermediate frequency domain results
  TEMP_TYPE real_temp[SIZE];
  TEMP_TYPE imag_temp[SIZE];

  // Calculate each frequency domain sample iteratively
  for (i = 0; i < SIZE; i += 1) {
    real_temp[i] = 0;
    imag_temp[i] = 0;

    for (j = 0; j < SIZE; j += 1) {
      // Table lookup replaces cos()/sin(): entry [i][j] holds the value for angle 2*pi*i*j/SIZE
      c = cos_coeff_table[i][j];
      s = sin_coeff_table[i][j];   // table already stores -sin(), so no negation here

      real_temp[i] += (real_sample[j] * c - imag_sample[j] * s);
      imag_temp[i] += (real_sample[j] * s + imag_sample[j] * c);
    }
  }

  // Perform an inplace DFT, i.e., copy result into the input arrays
  for (i = 0; i < SIZE; i += 1) {
    real_sample[i] = real_temp[i];
    imag_sample[i] = imag_temp[i];
  }
}
