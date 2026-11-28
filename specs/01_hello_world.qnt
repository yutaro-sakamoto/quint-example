// 01: The simplest Hello World. A single state variable that holds a greeting.
module hello_world {
  var greeting: str

  action init = greeting' = "Hello, World!"
  action step = greeting' = greeting

  val inv = greeting == "Hello, World!"

  run helloTest = init.then(step).expect(greeting == "Hello, World!")
}
