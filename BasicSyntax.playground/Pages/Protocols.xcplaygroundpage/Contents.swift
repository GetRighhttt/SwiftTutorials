//: [Previous](@previous)
//: # Protocols and extensions
//: A protocol declares requirements. A type conforms by providing the required properties and methods.

/// A type that can supply a label.
protocol Labeled {
    var name: String { get }

    /// Text to show when the type is displayed.
    var label: String { get }
}

//: An extension adds behavior to an existing type or provides a default implementation of a protocol requirement.

extension Labeled {
    var label: String {
        name
    }
}

/// A topic with a name that can be displayed directly.
struct Topic: Labeled {
    let name: String
}

/// A lesson with a numbered label.
struct Lesson: Labeled {
    let name: String
    let number: Int

    var label: String {
        "\(number). \(name)"
    }
}

/// Prints the label supplied by an item.
func printLabel(_ item: any Labeled) {
    print(item.label)
}

printLabel(Topic(name: "Swift")) // Swift
printLabel(Lesson(name: "Protocols", number: 10)) // 10. Protocols

//: any Labeled can hold a value of any conforming type. The next lesson shows how a generic function keeps track of the specific type.

//: [Next](@next)
