package main

import (
	_ "embed"
	"fmt"
)

//go:embed input.txt
var input string

func main() {
	fmt.Printf("Part 1: %d\n", Part1(input))
	fmt.Printf("Part 2: %d\n", Part2(input))
}

type Waypoint int

const (
	Red Waypoint = iota
	Orange
	Yellow
	Green
	Blue
	Violet
)

func Part1(input string) (totalDistance int) {
	prevWaypoint := Red // Robot always starts at Red
	for _, color := range []byte(input) {
		wp := ColorToWaypoint(color)
		if wp > prevWaypoint {
			// Forward color: r -> g = 3
			totalDistance += int(wp - prevWaypoint)
		} else {
			// Going to a previous color wraps around: r -> r = 6, o -> r = 5
			totalDistance += int(6 - (prevWaypoint - wp))
		}
		prevWaypoint = wp
	}
	return totalDistance
}

func Part2(input string) (totalDistance int) {
	distance := func(prevWaypoint, wp Waypoint) int {
		if wp > prevWaypoint {
			return int(wp - prevWaypoint)
		}
		return int(6 - (prevWaypoint - wp))
	}
	b := []byte("r" + input)
	for i := 0; i < len(b)-1; i++ {
		wp := ColorToWaypoint(b[i])
		availableWaypoints := b[i+1:]
		var longestDist, longestDistI int
		for j, c2 := range availableWaypoints {
			wp2 := ColorToWaypoint(c2)
			if dist := distance(wp, wp2); dist > longestDist {
				longestDist, longestDistI = dist, i+1+j
			}
		}
		b[i+1], b[longestDistI] = b[longestDistI], b[i+1]
	}
	return Part1(string(b)[1:])
}

func ColorToWaypoint(c byte) Waypoint {
	switch c {
	case 'r':
		return Red
	case 'o':
		return Orange
	case 'y':
		return Yellow
	case 'g':
		return Green
	case 'b':
		return Blue
	case 'v':
		return Violet
	default:
		panic(fmt.Sprintf("invalid color: %c", c))
	}
}
