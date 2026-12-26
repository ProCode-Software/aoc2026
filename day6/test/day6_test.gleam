import day6
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

const input =
  "7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3"

// gleeunit test functions end in `_test`
pub fn part1_test() {
  let result = day6.part1(input)
  assert result == 6
}
