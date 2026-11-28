// 08: A greeting represented as a record with a sender and a receiver.
module hello_records {
  type Message = { from: str, to: str, text: str }

  pure val USERS = Set("Alice", "Bob")
  var msg: Message

  action init = msg' = { from: "Alice", to: "World", text: "Hello, World!" }
  action step = nondet s = USERS.oneOf()
    msg' = { ...msg, from: s }

  val inv = msg.text == "Hello, World!" and USERS.contains(msg.from)

  run helloTest = init.then(msg' = { ...msg, from: "Bob" }).expect(msg.from == "Bob" and inv)
}
