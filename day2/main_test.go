package main_test

import (
	"testing"

	main "github.com/ProCode-Software/aoc2026/day2"
)

func TestPart1(t *testing.T) {
	tests := []struct {
		program  string
		distance int
	}{
		{"roygbv", 11},
		{"vbgyor", 30},
		{"vvvvvv", 35},
	}
	for _, tt := range tests {
		t.Run(tt.program, func(t *testing.T) {
			got := main.Part1(tt.program)
			if got != tt.distance {
				t.Errorf("expected %d, but got %d", tt.distance, got)
			}
		})
	}
}

func TestPart2(t *testing.T) {
	tests := []struct {
		program  string
		distance int
	}{
		{"rybryb", 32},
		{"vrvbvg", 33},
		{"groovyyoyo", 55},
		{"roygbvroygbvroygbv", 103},
	}
	for _, tt := range tests {
		t.Run(tt.program, func(t *testing.T) {
			got := main.Part2(tt.program)
			if got != tt.distance {
				t.Errorf("expected %d, but got %d", tt.distance, got)
			}
		})
	}
}
