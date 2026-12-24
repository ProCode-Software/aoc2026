local fs = require('@std/fs')
local tableext = require('@std/tableext')

local input = fs.readFileToString('input.txt'):split('\n')

-- Returns the product of the most common numbers
local function part1(input: { string }): number
    local freqs: { [string]: number } = {}
    for _, num in ipairs(input) do
        if num == '' then continue end
        freqs[num] = (freqs[num] or 0) + 1
    end

    local keys = tableext.keys(freqs)
    table.sort(keys, function(a, b): boolean
        return freqs[a] > freqs[b]
    end)

    local a, b, c = table.unpack(keys, 1, 3)
    return tonumber(a) :: number
        * tonumber(b) :: number
        * tonumber(c) :: number
end

-- Returns the product of the least common numbers
local function part2(input: { string }): number
    local freqs: { [string]: number } = {}
    for _, num in ipairs(input) do
        if num == '' then continue end
        freqs[num] = (freqs[num] or 0) + 1
    end

    local keys = tableext.keys(freqs)
    table.sort(keys, function(a, b): boolean
        return freqs[a] < freqs[b]
    end)

    local a, b, c = table.unpack(keys, 1, 3)
    return tonumber(a) :: number
        * tonumber(b) :: number
        * tonumber(c) :: number
end

print(`Part 1: {part1(input)}`)
print(`Part 2: {part2(input)}`)

return { part1 = part1, part2 = part2 }
