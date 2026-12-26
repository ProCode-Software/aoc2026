import gleam/dict.{type Dict}
import gleam/list
import gleam/option.{type Option, None, Some}

pub type Matrix(v) =
  Dict(Int, Dict(Int, v))

pub fn from_list(list_matrix: List(List(v))) -> Matrix(v) {
  list.index_map(list_matrix, fn(row, index) {
    let items =
      list.index_map(row, fn(item, index) { #(index, item) })
      |> dict.from_list
    #(index, items)
  })
  |> dict.from_list
}

pub fn set(matrix: Matrix(v), x: Int, y: Int, value: v) -> Matrix(v) {
  matrix
  |> dict.upsert(y, fn(maybe_row) {
    case maybe_row {
      Some(row) -> row |> dict.insert(x, value)
      None -> dict.from_list([#(x, value)])
    }
  })
}

pub fn get_row(matrix: Matrix(v), y: Int) -> Option(Dict(Int, v)) {
  dict.get(matrix, y) |> option.from_result
}
