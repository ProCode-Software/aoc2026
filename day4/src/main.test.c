#include <stdio.h>

#include "day4.c"

struct TestCase {
    char* input;
    int expected;
};

bool testPart1() {
    char INPUT[] =
        "rgbrgbrgbr\n\
?rv\n\
o??v???y\n\
??bg?v??\n\
??b?????\n\
???";
    const int EXPECTED = 16;

    int got = part1(INPUT);
    if (got != EXPECTED) {
        printf("Part 1 Test failed: expected %d, but got %d\n", EXPECTED, got);
        return false;
    }
    return true;
}

bool testPart2() {
    char INPUT[] =
        "rro??\n\
?g\n\
?g???\n\
??r?????\n\
??g?\n\
??\n\
yy?v?o\n\
???v\n\
b?g??\n\
?y??v?or\n\
????r?o\n\
??\n\
?????\n\
?r??v?r";
    const int EXPECTED = 16;

    int got = part2(INPUT);
    if (got != EXPECTED) {
        printf("Part 2 Test failed: expected %d, but got %d\n", EXPECTED, got);
        return false;
    }
    return true;
}

int main() {
    bool ok = testPart1() && testPart2();
    return ok ? 0 : 1;
}
