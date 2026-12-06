/*
This is DFT computation using matrix vector multiplication form.
Testbench for the streaming interface (hls::stream of AXI4-Stream packets).
INPUT:
	real_in, imag_in: Real and Imag parts of Complex signal in time domain.
OUTPUT:
	real_out, imag_out: Real and Imag parts of Complex signal in frequency domain.

*/

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "dft.h"

struct Rmse
{
	int num_sq;
	float sum_sq;
	float error;

	Rmse(){ num_sq = 0; sum_sq = 0; error = 0; }

	float add_value(float d_n)
	{
		num_sq++;
		sum_sq += (d_n*d_n);
		error = sqrtf(sum_sq / num_sq);
		return error;
	}

};


Rmse rmse_R,  rmse_I;

int main()
{
	SampleStream real_in, imag_in, real_out, imag_out;

	/* Same test input as the array testbench (real part = index, imaginary part = 0).
	   read() blocks in C simulation, so all samples are written before dft() is called. */
	for (int sample_index = 0; sample_index < SIZE; sample_index++) {
		StreamPacket real_packet;
		StreamPacket imag_packet;

		real_packet.data = (DTYPE)sample_index;
		imag_packet.data = 0.0f;
		real_packet.keep = -1;
		imag_packet.keep = -1;
		real_packet.strb = -1;
		imag_packet.strb = -1;
		real_packet.last = (sample_index == SIZE - 1);
		imag_packet.last = (sample_index == SIZE - 1);

		real_in.write(real_packet);
		imag_in.write(imag_packet);
	}

	// DFT
	dft(real_in, imag_in, real_out, imag_out);

	FILE * fp = fopen("out.gold.dat","r");
	if (fp == NULL) {
		printf("FAIL: cannot open out.gold.dat\n");
		return 1;
	}

	/* Read exactly SIZE results per output stream, check that TLAST is set on the
	   final beat only, and compare the values with the golden output. */
	int protocol_errors = 0;
	for (int bin_index = 0; bin_index < SIZE; bin_index++) {
		if (real_out.empty() || imag_out.empty()) {
			printf("FAIL: output stream ended after %d values\n", bin_index);
			fclose(fp);
			return 1;
		}
		StreamPacket real_packet = real_out.read();
		StreamPacket imag_packet = imag_out.read();

		bool expected_last = (bin_index == SIZE - 1);
		if ((bool)real_packet.last != expected_last || (bool)imag_packet.last != expected_last) {
			protocol_errors++;
		}

		int index;
		DTYPE gold_R, gold_I;
		if (fscanf(fp, "%d %f %f", &index, &gold_R, &gold_I) != 3) {
			printf("FAIL: out.gold.dat has fewer than %d lines\n", SIZE);
			fclose(fp);
			return 1;
		}
		rmse_R.add_value((float)real_packet.data - gold_R);
		rmse_I.add_value((float)imag_packet.data - gold_I);
	}
	fclose(fp);

	/* dft() must consume every input sample and produce no extra output beats */
	if (!real_in.empty() || !imag_in.empty() || !real_out.empty() || !imag_out.empty()) {
		protocol_errors++;
	}

	// printing error results
	printf("----------------------------------------------\n");
	printf("   RMSE(R)           RMSE(I)\n");
	printf("%0.15f %0.15f\n", rmse_R.error, rmse_I.error);
	printf("----------------------------------------------\n");

	if (rmse_R.error > 0.1 || rmse_I.error > 0.1 || protocol_errors > 0) {
		fprintf(stdout, "*******************************************\n");
		fprintf(stdout, "FAIL: Output DOES NOT match the golden output\n");
		if (protocol_errors > 0) {
			fprintf(stdout, "      (%d stream protocol error(s): TLAST or sample count)\n", protocol_errors);
		}
		fprintf(stdout, "*******************************************\n");
	    return 1;
	}else {
		fprintf(stdout, "*******************************************\n");
		fprintf(stdout, "PASS: The output matches the golden output!\n");
		fprintf(stdout, "*******************************************\n");
	    return 0;
	}

}
