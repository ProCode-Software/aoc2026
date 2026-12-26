package com.procodesoftware.aoc2026;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

/**
 * Hello world!
 *
 */
public class App {

    public static void main(String[] args) throws IOException {
        var file = new File("input.txt");
        // Help out users running this from the root of the repo
        if (!file.exists()) file = new File("day5/input.txt");

        var day5 = new Day5(Files.readString(file.toPath()));
        System.out.printf("Part 1: %d\n", day5.part1());
        System.out.printf("Part 2: %d\n", day5.part2());
    }
}
