#include<math.h>
#include "dft.h"
#include"coefficients32.h"
typedef double IN_TYPE; // Data type for the input signal
typedef double TEMP_TYPE; // Data type for the temporary variables

void dft(DTYPE real_sample[SIZE], DTYPE imag_sample[SIZE])
{
  //Write your code here
  int i, j;
  TEMP_TYPE w;
  TEMP_TYPE c, s;
  
  // Temporary arrays to hold the intermediate frequency domain results
  TEMP_TYPE real_temp[SIZE];
  TEMP_TYPE imag_temp[SIZE];
  
  // Calculate each frequency domain sample iteratively
  for (i = 0; i < SIZE; i += 1) {
    real_temp[i] = 0;
    imag_temp[i] = 0;
      
    // (2 * pi * i)/SIZE
    w = (2.0 * 3.141592653589 / SIZE) * (TEMP_TYPE)i;
      
    // Calculate the jth frequency sample sequentially
    for (j = 0; j < SIZE; j += 1) {
      // Utilize HLS tool to calculate sine and cosine values
      c = cos(j * w);
      s = -sin(j * w);
      // Multiply the current phasor with the appropriate input sample and keep
      // running sum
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
