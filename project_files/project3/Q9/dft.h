#ifndef DFT_H
#define DFT_H

#include <hls_stream.h>
#include <ap_axi_sdata.h>

typedef float DTYPE;
#define SIZE 1024 		/* SIZE OF DFT */

// One AXI4-Stream beat: 32-bit float data plus TKEEP/TSTRB/TLAST, without
// TUSER/TID/TDEST (same packet type as the "Axistream Multiple DMAs" lab).
using StreamPacket = hls::axis<DTYPE, 0, 0, 0>;
using SampleStream = hls::stream<StreamPacket>;

void dft(SampleStream &real_in, SampleStream &imag_in,
         SampleStream &real_out, SampleStream &imag_out);

#endif
