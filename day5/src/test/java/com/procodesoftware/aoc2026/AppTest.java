package com.procodesoftware.aoc2026;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

/**
 * Unit test for simple App.
 */
public class AppTest {

    final String input = "[9] [*9] [/2] [1->9] [oct] [bksp]";

    @Test
    public void part1ShouldMatchExample() {
        long got = new Day5(input).part1();
        assertEquals(4268, got);
    }

    @Test
    public void part2ShouldMatchExample() {
        long got = new Day5(input).part2();
        assertEquals(35332647, got);
    }
}
