local fs = require('@std/fs')

local input = fs.readFileToString('input.txt'):split('\n')

-- Returns the product of the most common numbers
local function part1(input: { string }): number
    local freqs: { [string]: number } = {}
    for _, num in ipairs(input) do
        if num == '' then continue end
        freqs[num] = (freqs[num] or 0) + 1
    end
    local freqPairs = {}
    for num, ct in pairs(freqs) do
        table.insert(freqPairs, { num = num, count = ct })
    end
    table.sort(freqPairs, function(a, b): boolean
        return a.count > b.count
    end)

    local a, b, c = table.unpack(freqPairs, 1, 3)
    return (tonumber(a.num) :: number)
        * (tonumber(b.num) :: number)
        * tonumber(c.num) :: number
end

-- Returns the product of the least common numbers
local function part2(input: { string }): number
    local freqs: { [string]: number } = {}
    for _, num in ipairs(input) do
        if num == '' then continue end
        freqs[num] = (freqs[num] or 0) + 1
    end
    local freqPairs = {}
    for num, ct in pairs(freqs) do
        table.insert(freqPairs, { num = num, count = ct })
    end
    table.sort(freqPairs, function(a, b): boolean
        return a.count < b.count
    end)

    local a, b, c = table.unpack(freqPairs, 1, 3)
    return (tonumber(a.num) :: number)
        * (tonumber(b.num) :: number)
        * tonumber(c.num) :: number
end

print(`Part 1: {part1(input)}`)
print(`Part 2: {part2(input)}`)

return { part1 = part1, part2 = part2 }
