//: [Previous](@previous)
//: # Classes
//: A class is a reference type. Two bindings can refer to the same instance, even when both bindings use let.

/// A person whose clothing can change.
class Person {
    var clothing: String
    let height: String

    /// Creates a person with the given clothing and height.
    init(clothing: String, height: String) {
        self.clothing = clothing
        self.height = height
    }
}

let stefan = Person(clothing: "Balenciaga", height: "5'10")
let samePerson = stefan
samePerson.clothing = "H&M"

print(stefan.clothing) // H&M
print(stefan === samePerson) // true

//: ## Inheritance
//: A subclass can override inherited methods. Classes don’t get a memberwise initializer. A subclass can inherit an initializer when it meets Swift’s initializer inheritance rules.

/// A singer with a name and age.
class Singer {
    let name: String
    let age: Int

    /// Creates a singer with the given name and age.
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }

    /// Prints the singer’s line.
    func sing() {
        print("La la la")
    }
}

/// A singer who performs rhythm and blues.
class RhythmAndBluesSinger: Singer {
    override func sing() {
        print("Here I am!")
    }
}

let bob = RhythmAndBluesSinger(name: "Bob", age: 25)
print(bob.name, bob.age) // Bob 25
bob.sing() // Here I am!

//: A designated subclass initializer sets its own stored properties before calling super.init.

/// A singer with a recorded noise level.
class AmplifiedSinger: Singer {
    let noiseLevel: Int

    /// Creates a singer with a recorded noise level.
    init(name: String, age: Int, noiseLevel: Int) {
        self.noiseLevel = noiseLevel
        super.init(name: name, age: age)
    }
}

let amplifiedSinger = AmplifiedSinger(name: "Bob", age: 30, noiseLevel: 30)
print(amplifiedSinger.name, amplifiedSinger.noiseLevel) // Bob 30

//: [Next](@next)
