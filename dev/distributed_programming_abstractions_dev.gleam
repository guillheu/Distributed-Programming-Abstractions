import gleam/int
import gleam/io
import system

pub fn main() -> Nil {
  let sys = echo system.start(10, hello_world)

  echo system.get_process(2, sys)
  Nil
}

fn hello_world(process_id: Int) -> Nil {
  io.println("Hello Gleam from " <> int.to_string(process_id))
}
