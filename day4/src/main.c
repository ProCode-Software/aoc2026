#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "day4.c"

char INPUT[] = {
#embed "../input.txt"
};

int main() {
    {
        char* input = strdup(INPUT);
        printf("Part 1: %d\n", part1(input));
        free(input);
    }
    {
        char* input = strdup(INPUT);
        printf("Part 2: %d\n", part2(input));
        free(input);
    }
    return 0;
}
