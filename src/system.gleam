import gleam/dict.{type Dict}
import gleam/int
import process

pub opaque type System {
  System(processes: Dict(Int, process.Process))
}

pub fn start(processes amount: Int, run run: process.ProcessFunction) -> System {
  int.range(1, amount + 1, [], fn(processes, new_process_id) {
    [#(new_process_id, process.new(new_process_id, run)), ..processes]
  })
  |> dict.from_list
  |> System
}

pub fn get_process(
  index index: Int,
  system system: System,
) -> Result(process.Process, Nil) {
  dict.get(system.processes, index)
}
