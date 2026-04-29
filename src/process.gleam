import gleam/bool
import gleam/erlang/atom.{type Atom}
import gleam/erlang/process.{type Pid}
import gleam/int
import gleam/result
import gleam/string

pub opaque type Process {
  Process(run: ProcessFunction, pid: Pid)
}

pub type ProcessFunction =
  fn() -> Nil

// ProcessFunction takes in the process ID

const process_prefix = "something-"

pub opaque type System {
  System(processes: List(Process))
}

pub fn start_system(processes amount: Int, run run: ProcessFunction) -> System {
  int.range(1, amount + 1, [], fn(processes, new_process_id) {
    let assert Ok(new_process) = new(new_process_id, run)
      as {
        "Failed to create process with id " <> int.to_string(new_process_id)
      }
    [new_process, ..processes]
  })
  |> System
}

fn new(index id: Int, run run: ProcessFunction) -> Result(Process, Nil) {
  let process_name = process_prefix <> int.to_string(id)
  case atom.get(process_name) {
    Ok(_) -> Error(Nil)
    Error(_) -> {
      let process_name = atom.create(process_name)
      let pid = do_start(process_name, run)
      Process(run, pid)
      |> Ok
    }
  }
}

pub type RankError {
  UnnamedProcess
  ProcessNameDoesNotMatchPrefix
  ProcessSuffixIsNotInteger
}

pub fn rank() -> Result(Int, RankError) {
  let found_name = do_identity()
  use name_atom <- result.try(
    found_name |> result.replace_error(UnnamedProcess),
  )
  let name = atom.to_string(name_atom)
  use <- bool.guard(
    !string.starts_with(name, process_prefix),
    Error(ProcessNameDoesNotMatchPrefix),
  )
  let id_str = string.drop_start(name, string.length(process_prefix))
  int.parse(id_str) |> result.replace_error(ProcessSuffixIsNotInteger)
}

@external(erlang, "ffi", "start")
fn do_start(name: Atom, func: fn() -> any) -> Pid

@external(erlang, "ffi", "identity")
fn do_identity() -> Result(Atom, Nil)
