// 06: Build the sentence "Hello, World!" word by word in a list.
module hello_list {
  pure val WORDS = ["Hello", ",", "World", "!"]
  var output: List[str]

  action init = output' = []
  action step = any {
    all { output.length() < WORDS.length(), output' = output.append(WORDS[output.length()]) },
    all { output.length() == WORDS.length(), output' = output },
  }

  val inv = output == WORDS.slice(0, output.length())

  run helloTest = init.then(WORDS.length().reps(_ => step)).expect(output == WORDS)
}
