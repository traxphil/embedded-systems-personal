#include "dft.h"
#include "coefficients1024.h"

typedef double TEMP_TYPE; // accumulator type, unchanged from the Q6b baseline

void dft(SampleStream &real_in, SampleStream &imag_in,
         SampleStream &real_out, SampleStream &imag_out)
{
#pragma HLS INTERFACE mode=axis port=real_in
#pragma HLS INTERFACE mode=axis port=imag_in
#pragma HLS INTERFACE mode=axis port=real_out
#pragma HLS INTERFACE mode=axis port=imag_out
#pragma HLS INTERFACE mode=s_axilite port=return

  // Local copies of the time-domain input and the frequency-domain result
  DTYPE real_sample[SIZE];
  DTYPE imag_sample[SIZE];
  TEMP_TYPE real_temp[SIZE];
  TEMP_TYPE imag_temp[SIZE];

  /* Read the whole input first: every output bin needs every input sample,
     but a stream can only be read once, so it is buffered in local arrays. */
read_input:
  for (int sample_index = 0; sample_index < SIZE; sample_index++) {
    real_sample[sample_index] = real_in.read().data;
    imag_sample[sample_index] = imag_in.read().data;
  }

  /* Baseline DFT from Q6b, unchanged: outer loop over the frequency index,
     inner loop over the time index, coefficients from the 1D tables. */
dft_outer:
  for (int freq_index = 0; freq_index < SIZE; freq_index++) {
    real_temp[freq_index] = 0;
    imag_temp[freq_index] = 0;

  dft_inner:
    for (int time_index = 0; time_index < SIZE; time_index++) {
      // W^(i*j) is periodic in i*j with period SIZE, so one table period is enough
      int coeff_index = (freq_index * time_index) % SIZE;
      TEMP_TYPE cos_value = cos_coefficients_table[coeff_index];
      TEMP_TYPE sin_value = sin_coefficients_table[coeff_index]; // table stores -sin()

      real_temp[freq_index] += (real_sample[time_index] * cos_value - imag_sample[time_index] * sin_value);
      imag_temp[freq_index] += (real_sample[time_index] * sin_value + imag_sample[time_index] * cos_value);
    }
  }

  /* Stream the result out. TKEEP/TSTRB mark all 4 bytes as valid, and TLAST on
     the final beat ends the packet so the receiving DMA transfer completes. */
write_output:
  for (int bin_index = 0; bin_index < SIZE; bin_index++) {
    StreamPacket real_packet;
    StreamPacket imag_packet;

    real_packet.data = real_temp[bin_index];
    imag_packet.data = imag_temp[bin_index];
    real_packet.keep = -1;
    imag_packet.keep = -1;
    real_packet.strb = -1;
    imag_packet.strb = -1;
    real_packet.last = (bin_index == SIZE - 1);
    imag_packet.last = (bin_index == SIZE - 1);

    real_out.write(real_packet);
    imag_out.write(imag_packet);
  }
}
