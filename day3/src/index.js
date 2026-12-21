import { join } from 'path'

export class Day3 {
    /** @type {string[]} */
    lines

    /** @param {string} input */
    constructor(input) {
        this.lines = input.split('\n')
    }

    part1() {
        let totalSquares = 0
        for (const [y, row] of this.lines.entries()) {
            for (let x = 0; x < row.length - 1; x++) {
                if (row[x] == '#')
                    totalSquares += this.#findSquaresFromTopLeftCorner(x, y)
            }
        }
        return totalSquares
    }

    /** @param {number} x @param {number} y */
    #findSquaresFromTopLeftCorner(x, y) {
        // For each top-left corner, record other #'s on the row (top-right corners)
        const row = this.lines[y]
        /** @type {number[]} */
        const topRightCorners = []
        for (let x2 = x + 1; x2 < row.length; x2++) {
            if (row[x2] == '#') topRightCorners.push(x2)
        }

        let totalSquares = 0
        for (const x2 of topRightCorners) {
            // A square is formed if a row (down the same amount as x2 - x) has '#'
            // in the same x-coordinates
            if (this.#formsSquare(x, x2, y)) totalSquares++
        }
        return totalSquares
    }
    /**
     * @param {number} leftX @param {number} rightX
     * @param {number} topY
     */
    #formsSquare(leftX, rightX, topY) {
        const cornerDistance = rightX - leftX
        // A square is formed if there are two '#' in the same x-coordinates
        // cornerDistance rows down
        const bottomEdge = this.lines[topY + cornerDistance]
        if (!bottomEdge) return false
        return bottomEdge[leftX] == '#' && bottomEdge[rightX] == '#'
    }

    // Part 2
    // =========
    part2() {
        let totalSquares = 0
        for (const [y, row] of this.lines.entries()) {
            for (let x = 0; x < row.length - 1; x++) {
                if (row[x] == '#')
                    totalSquares += this.#findDiagonalSquaresFromTopLeftCorner(x, y)
            }
        }
        return totalSquares
    }

    /** @param {number} x @param {number} y */
    #findDiagonalSquaresFromTopLeftCorner(x, y) {
        const isCorner = (x, y) => this.lines[y]?.[x] == '#'
        let totalSquares = 0
        // The top right corner can be found anywhere to the right of (but not the
        // same as) the top left, and anywhere below it
        for (let y2 = y; y2 < this.lines.length; y2++) {
            const nextRow = this.lines[y2]
            for (let x2 = x + 1; x2 < nextRow.length; x2++) {
                const distRight = x2 - x
                const distDown = y2 - y

                // A diagonal square is formed if:
                /*
                Corner #:
                2. Right distRight, Down distDown from TL
                3. Down distRight, Left distDown from TR
                4. Down distRight, Left distDown from TL */
                const isSquare =
                    isCorner(x2, y2) && // Top right
                    isCorner(x2 - distDown, y2 + distRight) && // Bottom right
                    isCorner(x - distDown, y + distRight) // Bottom left
                if (isSquare) totalSquares++
            }
        }
        return totalSquares
    }
}

if (import.meta.main) {
    const input = await Bun.file(join(import.meta.dir, '../input.txt')).text()
    const day3 = new Day3(input)

    console.log('Part 1:', day3.part1(input))
    console.log('Part 2:', day3.part2(input))
}
