import gleam/int
import gleam/io
import process

pub fn main() -> Nil {
  let sys = echo process.start_system(10, hello_world)
  hello_world()
  Nil
}

fn hello_world() -> Nil {
  case process.rank() {
    Ok(rank) ->
      io.println(
        "Hello Distributed System from process " <> int.to_string(rank),
      )
    Error(_) ->
      io.println("Hello from a process outside the distributed system")
  }
}
