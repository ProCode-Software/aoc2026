import { expect, test, describe } from 'bun:test'
import { Day3 } from './index.js'

describe('part1', () => {
    const testCases = [
        [
            `#...#
        .....
        .....
        .....
        #...#`,
            1,
        ],
        [
            `.#..#
        .....
        .....
        .#..#
        .....`,
            1,
        ],
        [
            `#...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#`,
            2,
        ],
        [
            `#.#.#
        .....
        #.#.#
        .....
        #.#.#`,
            5,
        ],
        [
            `#####
        #####
        #####
        #####
        #####`,
            30,
        ],
    ]
    for (const [i, [input, expectedCount]] of testCases.entries()) {
        test(`case ${i}`, () => {
            const numSquares = new Day3(input.replaceAll(' ', '')).part1()
            expect(numSquares).toBe(expectedCount)
        })
    }
})

describe('part2', () => {
    const testCases = [
        [
            `#...#
        .....
        .....
        .....
        #...#`,
            1,
        ],
        [
            `.#...
            ....#
            .....
            #....
            ...#.`,
            1,
        ],
        [
            `..#..
            .....
            #...#
            .....
            ..#..`,
            1,
        ],
        [
            `#..#..#
       .......
       .......
       #..#..#
       .......
       .......
       #..#..#`,
            6,
        ],
        [
            `..#....
       ....#..
       .#....#
       ...#...
       #....#.
       ..#....
       ....#..`,
            6,
        ],
        [
            `#.###
            .##.#
            ##.##
            .#.#.
            .##.#`,
            5,
        ],
        [
            `#######
       #######
       #######
       #######
       #######
       #######
       #######`,
            196,
        ],
    ]
    for (const [i, [input, expectedCount]] of testCases.entries()) {
        test(`case ${i}`, () => {
            const numSquares = new Day3(input.replaceAll(' ', '')).part2()
            expect(numSquares).toBe(expectedCount)
        })
    }
})
