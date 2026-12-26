package com.procodesoftware.aoc2026;

/**
 * Control
 */
public interface Control {
    public long eval(long currentDisplay);

    public static class AppendControl implements Control {

        long number;

        public AppendControl(long numberToAppend) {
            number = numberToAppend;
        }

        public long eval(long current) {
            return current * 10 + number;
        }
    }

    public static class MultiplyControl implements Control {

        long factor;

        public MultiplyControl(long factor) {
            this.factor = factor;
        }

        public long eval(long current) {
            return current * factor;
        }
    }

    public static class DivideControl implements Control {

        long divisor;

        public DivideControl(long divisor) {
            this.divisor = divisor;
        }

        public long eval(long current) {
            return current / divisor;
        }
    }

    public static class ReplaceControl implements Control {

        long from, to;

        public ReplaceControl(long from, long to) {
            this.from = from;
            this.to = to;
        }

        public long eval(long current) {
            String currDisplay = Long.toString(current);
            // Convert the initial and target numbers to strings
            String fromString = Long.toString(from),
                toString = Long.toString(to);

            String newDisplay = currDisplay.replaceAll(fromString, toString);
            return Long.parseLong(newDisplay);
        }
    }

    public static class OctalControl implements Control {

        public long eval(long current) {
            String octalString = Long.toOctalString(current);
            return Long.parseUnsignedLong(octalString);
        }
    }

    public static class BackspaceControl implements Control {

        public long eval(long current) {
            return current / 10;
        }
    }

    public static Control parse(String input) throws IllegalArgumentException {
        if (
            !input.startsWith("[") || !input.endsWith("]")
        ) throw new IllegalArgumentException(
            "'" + input + "' must be surrounded by brackets ('[...]')"
        );
        String inner = input.substring(1, input.length() - 1);

        if (inner.equals("oct")) return new OctalControl(); // [oct]
        if (inner.equals("bksp")) return new BackspaceControl(); // [bksp]
        if (inner.charAt(0) == '*') {
            // [*N]
            long factor = Long.parseLong(inner.substring(1));
            return new MultiplyControl(factor);
        }
        if (inner.charAt(0) == '/') {
            // [/N]
            long divisor = Long.parseLong(inner.substring(1));
            return new DivideControl(divisor);
        }
        if (inner.contains("->")) {
            // Replace: [A->B]
            String[] fromAndTo = inner.split("->", 2);
            if (fromAndTo.length != 2) throw new IllegalArgumentException(
                "Expected '" + input + "' to be in the format '[N1->N2]'"
            );
            long from = Long.parseLong(fromAndTo[0]),
                to = Long.parseLong(fromAndTo[1]);
            return new ReplaceControl(from, to);
        }
        return new AppendControl(Long.parseLong(inner)); // [N]
    }
}
