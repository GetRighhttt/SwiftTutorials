//: [Previous](@previous)
//: # Generics
//: A generic function works with more than one type. A constraint describes what the type must support.

/// Returns the larger of two comparable values.
func larger<Value: Comparable>(_ first: Value, _ second: Value) -> Value {
    first >= second ? first : second
}

let highScore: Int = larger(7, 11)
let laterLetter: String = larger("A", "C")
print(highScore) // 11
print(laterLetter) // C

//: A generic function can refer to an associated type, such as the element type of a Collection.

/// Returns the first element, or the supplied fallback when the collection is empty.
func firstElement<Items: Collection>(
    in items: Items,
    default fallback: Items.Element
) -> Items.Element {
    items.first ?? fallback
}

print(firstElement(in: [10, 20], default: 0)) // 10
print(firstElement(in: [String](), default: "Empty")) // Empty

//: [Next](@next)
