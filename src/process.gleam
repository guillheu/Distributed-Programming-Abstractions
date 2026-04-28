import gleam/erlang/process.{type Pid}

pub opaque type Process {
  Process(index: Int, run: ProcessFunction, pid: Pid)
}

pub type ProcessFunction =
  fn(Int) -> Nil

// ProcessFunction takes in the process ID

pub fn new(index index: Int, run run: ProcessFunction) -> Process {
  let pid = process.spawn_unlinked(fn() { run(index) })
  Process(index, run, pid)
}

pub fn rank(process process: Process) -> Int {
  process.index
}
