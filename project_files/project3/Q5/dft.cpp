#include "dft.h"
#include "coefficients32_2D.h"

#define F 32
#define UF 1

typedef double TEMP_TYPE; // Data type for the temporary variables

void dft(const DTYPE real_in[SIZE], const DTYPE imag_in[SIZE],
         DTYPE real_out[SIZE], DTYPE imag_out[SIZE])
{
  int i, j;
  TEMP_TYPE c, s;

  #pragma HLS ARRAY_PARTITION variable=real_in  block factor=F dim=1
  #pragma HLS ARRAY_PARTITION variable=imag_in  block factor=F dim=1
  #pragma HLS ARRAY_PARTITION variable=real_out block factor=F dim=1
  #pragma HLS ARRAY_PARTITION variable=imag_out block factor=F dim=1
  #pragma HLS ARRAY_PARTITION variable=cos_coeff_table block factor=F dim=2
  #pragma HLS ARRAY_PARTITION variable=sin_coeff_table block factor=F dim=2
 
  // Temporary arrays to hold the intermediate frequency domain results
  TEMP_TYPE real_temp[SIZE];
  TEMP_TYPE imag_temp[SIZE];

  #pragma HLS ARRAY_PARTITION variable=real_temp block factor=F dim=1
  #pragma HLS ARRAY_PARTITION variable=imag_temp block factor=F dim=1


  // Calculate each frequency domain sample iteratively
  for (i = 0; i < SIZE; i += 1) {
    real_temp[i] = 0;
    imag_temp[i] = 0;

    for (j = 0; j < SIZE; j += 1) {
	  #pragma HLS UNROLL factor=1
      // Table lookup replaces cos()/sin(): entry [i][j] holds the value for angle 2*pi*i*j/SIZE
      // #pragma HLS PIPELINE II=1  // removed for q5
      c = cos_coeff_table[i][j];
      s = sin_coeff_table[i][j];   // table already stores -sin(), so no negation here

      real_temp[i] += (real_in[j] * c - imag_in[j] * s);
      imag_temp[i] += (real_in[j] * s + imag_in[j] * c);
    }
  }

  // Store the frequency-domain result in the separate output arrays.
  for (i = 0; i < SIZE; i += 1) {
    // #pragma HLS PIPELINE II=1  // removed for q5
    real_out[i] = real_temp[i];
    imag_out[i] = imag_temp[i];
  }
}

