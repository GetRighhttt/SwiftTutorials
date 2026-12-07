//: [Previous](@previous)
//: # Structures
//: A structure groups properties and methods into a value type. An assignment makes a logically independent copy.
//: A var binding lets you change its mutable properties. A let binding keeps the entire value fixed.

/// A person’s outfit and height.
struct Person {
    var clothing: String
    let height: String

    /// A sentence describing the person.
    var description: String {
        "I'm wearing \(clothing) and I'm \(height) tall."
    }

    /// Changes the person's outfit.
    mutating func changeClothing(to clothing: String) {
        self.clothing = clothing
    }
}

//: Swift provides a memberwise initializer here because Person declares no initializer of its own.

let stefan = Person(clothing: "Balenciaga", height: "5'10")
print(stefan.clothing) // Balenciaga
print(stefan.height) // 5'10

var stefanCopy = stefan
stefanCopy.changeClothing(to: "H&M")

print(stefan.description) // I'm wearing Balenciaga and I'm 5'10 tall.
print(stefanCopy.description) // I'm wearing H&M and I'm 5'10 tall.

//: [Next](@next)
