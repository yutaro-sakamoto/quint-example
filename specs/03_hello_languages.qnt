// 03: Nondeterministically say Hello in different languages.
module hello_languages {
  pure val GREETINGS = Set("Hello, World!", "こんにちは、世界！", "Hola, Mundo!", "Bonjour, le monde!")
  var greeting: str

  action init = greeting' = "Hello, World!"
  action step = nondet g = GREETINGS.oneOf()
    greeting' = g

  val inv = GREETINGS.contains(greeting)

  run helloTest = init.then(greeting' = "こんにちは、世界！").expect(inv)
}
