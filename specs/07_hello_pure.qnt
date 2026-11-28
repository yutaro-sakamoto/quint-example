// 07: Hello World with a pure function that translates by language code.
module hello_pure {
  pure def greet(lang: str): str =
    if (lang == "ja") "こんにちは、世界！"
    else if (lang == "es") "Hola, Mundo!"
    else "Hello, World!"

  pure val LANGS = Set("en", "ja", "es")
  var lang: str
  var last: str

  action init = all { lang' = "en", last' = greet("en") }
  action step = nondet l = LANGS.oneOf()
    all { lang' = l, last' = greet(l) }

  val inv = last == greet(lang)

  run greetTest = all {
    assert(greet("en") == "Hello, World!"),
    assert(greet("ja") == "こんにちは、世界！"),
    assert(greet("unknown") == "Hello, World!"),
  }
  run helloTest = init.then(step).expect(inv)
}
