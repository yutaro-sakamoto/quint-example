// 09: Hello and Goodbye modeled with a sum type and pattern matching.
module hello_sum_type {
  type Greeting = Hello(str) | Goodbye(str) | Silent

  pure def render(g: Greeting): (str, str) = match g {
    | Hello(name) => ("Hello", name)
    | Goodbye(name) => ("Goodbye", name)
    | Silent => ("", "")
  }

  var state: Greeting

  action init = state' = Silent
  action step = match state {
    | Silent => state' = Hello("World")
    | Hello(name) => state' = Goodbye(name)
    | Goodbye(_) => state' = Silent
  }

  val inv = render(state)._2 == "" or render(state)._2 == "World"

  run helloTest = init.then(step).expect(render(state) == ("Hello", "World"))
    .then(step).expect(render(state) == ("Goodbye", "World"))
}
