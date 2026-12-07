//: [Previous](@previous)
//: # Memory management
//: Automatic Reference Counting (ARC) keeps a class instance alive while there’s a strong reference to it.
//: When two instances would otherwise keep each other alive, make one relationship weak if the other instance may go away first.

/// A player who owns access to a team.
class Player {
    let name: String
    var team: Team?

    init(name: String) {
        self.name = name
    }
}

/// A team that refers to its captain without owning the captain.
class Team {
    let name: String
    weak var captain: Player?

    init(name: String) {
        self.name = name
    }
}

let team = Team(name: "Ospreys")

do {
    let stefan = Player(name: "Stefan")
    stefan.team = team
    team.captain = stefan
    print(team.captain?.name ?? "No captain") // Stefan
}

print(team.captain?.name ?? "No captain") // No captain

//: A weak reference becomes nil when the instance is released. An unowned reference assumes the instance will outlive the reference and traps if accessed after deallocation.
//: Stored closures also capture class instances strongly by default. Review who owns the closure before choosing a capture list.

//: [Next](@next)
