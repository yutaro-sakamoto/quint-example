// 02: Say "Hello, World!" up to 10 times, counting each greeting.
module hello_counter {
  pure val MAX = 10
  var count: int

  action init = count' = 0
  action step = any {
    all { count < MAX, count' = count + 1 },
    all { count == MAX, count' = count },
  }

  val inv = 0 <= count and count <= MAX

  run helloTest = init.then(MAX.reps(_ => step)).expect(count == MAX)
}
