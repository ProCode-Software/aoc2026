package com.procodesoftware.aoc2026;

import com.procodesoftware.aoc2026.Control.AppendControl;
import com.procodesoftware.aoc2026.Control.ReplaceControl;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * Day5
 */
public class Day5 {

    String input;
    Set<Control> controls;

    public Day5(String input) {
        this.input = input;
        // Parse the controls
        controls = Arrays.asList(input.split(" "))
            .stream()
            .map(Control::parse)
            .collect(Collectors.toSet());
    }

    public long part1() {
        // Divide the controls into 2 sets, with one only containing append
        // controls, and the other containing the rest
        HashSet<Control> beginControls = new HashSet<>();
        for (Control control : controls) {
            if (control instanceof AppendControl appendControl) {
                beginControls.add(appendControl);
            } else if (
                control instanceof ReplaceControl replaceControl &&
                replaceControl.from == 0
            ) {
                beginControls.add(replaceControl);
            }
        }

        var uniqueResults = new HashSet<Long>(Math.powExact(controls.size(), 3));
        // Combinations must begin with append controls or replace controls that replace 0 [0->N].
        // Combinations are of UP TO 3 buttons
        for (var ctrl1 : beginControls) {
            long currCombination1 = 0L;
            uniqueResults.add((currCombination1 = ctrl1.eval(currCombination1)));

            for (var ctrl2 : controls) {
                long currCombination2 = currCombination1;
                uniqueResults.add((currCombination2 = ctrl2.eval(currCombination2)));

                for (var ctrl3 : controls) {
                    long currCombination3 = currCombination2;
                    uniqueResults.add((currCombination3 = ctrl3.eval(currCombination3)));
                    uniqueResults.add(currCombination2);
                }
            }
        }

        // Take the sum of all unique numbers
        return uniqueResults.stream().reduce(0L, Long::sum);
    }

    public long part2() {
        // Divide the controls into 2 sets, with one only containing append
        // controls, and the other containing the rest.
        //
        // Combinations must begin with append controls or replace controls that replace 0 [0->N].
        HashSet<Control> beginControls = new HashSet<>();
        for (Control control : controls) {
            if (control instanceof AppendControl appendControl) {
                beginControls.add(appendControl);
            } else if (
                control instanceof ReplaceControl replaceControl &&
                replaceControl.from == 0
            ) {
                beginControls.add(replaceControl);
            }
        }

        var uniqueResults = new HashSet<Long>(
            Math.powExact(controls.size(), controls.size())
        );
        // Combinations are of any amount of buttons, but none that will result in more
        // than 4 digits.
        ArrayDeque<Long> queue = new ArrayDeque<>();
        queue.add(0L);

        Long display = 0L;
        do {
            for (Control control : controls) {
                long newDisplay = control.eval(display);
                if (newDisplay > 9999) continue;
                if (uniqueResults.add(newDisplay)) queue.add(newDisplay);
            }
        } while ((display = queue.pollLast()) != null);

        // Take the sum of all unique numbers
        return uniqueResults.stream().reduce(0L, Long::sum);
    }
}
