local day1 = require('@day1')
local test = require('@std/test')

local input = [[57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76]]

test.case('part1', function(asserts)
    local result = day1.part1(input:split('\n'))
    asserts.eq(result, 186276)
end)

test.case('part2', function(asserts)
    local result = day1.part2(input:split('\n'))
    asserts.eq(result, 193050)
end)
