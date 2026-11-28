// 10: Two processes exchange "Hello" and "World" through a mailbox.
module hello_mailbox {
  var mailbox: Set[str]
  var received: List[str]

  action init = all { mailbox' = Set(), received' = [] }

  action sendHello = all {
    received.length() == 0, not(mailbox.contains("Hello")),
    mailbox' = mailbox.union(Set("Hello")), received' = received,
  }
  action receiveHello = all {
    mailbox.contains("Hello"),
    mailbox' = mailbox.exclude(Set("Hello")).union(Set("World")),
    received' = received.append("Hello"),
  }
  action receiveWorld = all {
    mailbox.contains("World"),
    mailbox' = mailbox.exclude(Set("World")),
    received' = received.append("World"),
  }
  action done = all { received.length() == 2, mailbox' = mailbox, received' = received }

  action step = any { sendHello, receiveHello, receiveWorld, done }

  val inv = received == [] or received == ["Hello"] or received == ["Hello", "World"]

  run helloTest = init.then(sendHello).then(receiveHello).then(receiveWorld)
    .expect(received == ["Hello", "World"] and mailbox == Set())
}
