// 05: Alternate between the words "Hello" and "World".
module hello_toggle {
  var word: str

  action init = word' = "Hello"
  action step = word' = if (word == "Hello") "World" else "Hello"

  val inv = word == "Hello" or word == "World"

  run helloTest = init.then(step).expect(word == "World").then(step).expect(word == "Hello")
}
