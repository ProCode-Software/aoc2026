#include <string.h>

int simplestInstructions(char barcode[]) {
    unsigned long barcodeLen = strlen(barcode);
    // Strip leading '?'
    for (unsigned i = 0; i < barcodeLen; i++) {
        if (barcode[0] == '?') {
            barcode++;
            barcodeLen--;
        }
    }
    if (barcodeLen <= 1) return 1;  // Would be 0 if it is only '?'s

    // Try different pattern lengths up to the length of the barcode
    for (unsigned barcodeI = 1; barcodeI < barcodeLen; barcodeI++) {
        unsigned long patternLen = barcodeI;
        char pattern[patternLen];
        // The pattern will be the first 'barcodeI' characters from the barcode
        strncpy(pattern, barcode, sizeof(pattern));

        // Build and verify the pattern
        for (unsigned colorI = 0; colorI < barcodeLen; colorI++) {
            char colorInPattern = pattern[colorI % patternLen];
            char colorInBarcode = barcode[colorI];
            if (colorInPattern == '?') pattern[colorI % patternLen] = colorInBarcode;
            if (colorInBarcode != '?' && colorInBarcode != pattern[colorI % patternLen])
                goto nextPatternLength;  // Doesn't match
        }
        return patternLen;  // This pattern matches
    nextPatternLength:;
    }
    return barcodeLen;
}

int part1(char input[]) {
    int total = 0;
    int lineI = 0;
    for (char* line = strtok(input, "\n"); line != nullptr;
         line = strtok(nullptr, "\n")) {
        total += simplestInstructions(line);
        lineI++;
    }
    return total;
}

int part2(char input[]) {
    // Concatenate the barcodes into a single one
    char longBarcode[strlen(input)];
    longBarcode[0] = '\0';
    unsigned longBarcodeLen = 0;

    for (char* line = strtok(input, "\n"); line != nullptr;
         line = strtok(nullptr, "\n")) {
        strcat(longBarcode, line);
        longBarcodeLen += strlen(line);
    }
    longBarcode[longBarcodeLen] = '\0';

    return simplestInstructions(longBarcode);
}
