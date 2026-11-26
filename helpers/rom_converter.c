#include <stdio.h>
#include <stdlib.h>

// Done to convert a raw rom file to a binary file which $readmemh can read
int main(int argc, char* argv[]) {
	if (argc != 3) {
		printf("Usage: %s <input_file> <output_file>\n", argv[0]);
		return 1;
	}

	FILE* input_file = fopen(argv[1], "rb");
	if (input_file == NULL) {
		printf("Error opening input file: %s\n", argv[1]);
		return 1;
	}

	FILE* output_file = fopen(argv[2], "w");
	if (output_file == NULL) {
		printf("Error opening output file: %s\n", argv[2]);
		fclose(input_file);
		return 1;
	}

	// read 8 bits at once and ouput them for output followed by \n to match the format of $readmemh
	unsigned char buffer;

	while (fread(&buffer, sizeof(unsigned char), 1, input_file) == 1) {
		fprintf(output_file, "%02X", buffer);
		fprintf(output_file, "\n");
	}

	fclose(input_file);
	fclose(output_file);
}