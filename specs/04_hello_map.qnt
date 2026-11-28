// 04: Greet a set of people one by one, tracking who has been greeted in a map.
module hello_map {
  pure val PEOPLE = Set("Alice", "Bob", "Carol")
  var greeted: str -> bool

  action init = greeted' = PEOPLE.mapBy(_ => false)
  action greet(p: str): bool = all {
    not(greeted.get(p)),
    greeted' = greeted.set(p, true),
  }
  action step = any {
    nondet p = PEOPLE.oneOf()
    greet(p),
    all { PEOPLE.forall(p => greeted.get(p)), greeted' = greeted },
  }

  val inv = greeted.keys() == PEOPLE

  run helloTest = init.then(greet("Alice")).then(greet("Bob")).then(greet("Carol"))
    .expect(PEOPLE.forall(p => greeted.get(p)))
}
