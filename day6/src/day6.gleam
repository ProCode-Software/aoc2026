import dict_matrix
import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{Some}
import gleam/order
import gleam/string
import simplifile

pub fn main() -> Nil {
  let assert Ok(input) = simplifile.read(from: "./input.txt")
  let part1_result = part1(input)
  io.println("Part 1: " <> int.to_string(part1_result))
}

pub fn part1(input: String) -> Int {
  let lines = string.split(input, on: "\n")
  let dep_map = create_dep_map(from: lines, to: dict.new())
  let light_array = []
  create_light_array(dep_map, light_array, dict.to_list(dep_map))
}

fn create_dep_map(
  from lines: List(String),
  to dep_map: Dict(Int, List(Int)),
) -> Dict(Int, List(Int)) {
  case lines {
    [line, ..lines] -> {
      let assert Ok(#(from_str, to_ids_str)) = string.split_once(line, on: "-")
      let assert Ok(from) = int.parse(from_str)
      let to =
        string.split(to_ids_str, ",")
        |> list.map(fn(str) {
          let assert Ok(to) = int.parse(str)
          to
        })
      let connections = dep_map |> dict.insert(from, to)
      create_dep_map(lines, connections)
    }
    [] -> dep_map
  }
}

/// Uses index dicts instead of lists
type LightArray =
  dict_matrix.Matrix(Int)

fn create_light_array(
  dep_map: Dict(Int, List(Int)),
  light_array: LightArray,
  queue: List(#(Int, List(Int))),
) -> LightArray {
  case queue {
    [] -> light_array
    [#(id, deps), ..queue] -> {
      let light_count = dep_map |> dict.size
      let assert Ok(side_length) = int.square_root(light_count)
      let side_length = side_length |> float.truncate

      // Top left edge
      let light_array =
        set_top_left_edge(queue)
        |> fix_first_edge(dep_map, 2, side_length)
    }
  }
}

fn set_top_left_edge(queue: List(#(Int, List(Int)))) -> LightArray {
  case queue {
    [#(id, [dep1, dep2])] -> [[id, dep1], [dep2]] |> dict_matrix.from_list
    [_, ..queue] -> set_top_left_edge(queue)
    [] -> panic as "Top left edge not found"
  }
}

fn fix_first_edge(
  light_array: LightArray,
  dep_map: Dict(Int, List(Int)),
  x: Int,
  side_length: Int,
) -> LightArray {
  case x < side_length {
    False -> light_array
    True -> {
      let assert Some(top_row) = light_array |> dict_matrix.get_row(0)
      // let assert Ok(above_id) = list.

      fix_first_edge(light_array, dep_map, x + 1, side_length)
    }
  }
}
