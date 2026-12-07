//: [Previous](@previous)
//: # Optionals
//: An optional has a known wrapped type. It contains a value of that type or nil.

let nickname: String? = nil
print(nickname ?? "Guest") // Guest

//: Optional binding makes the unwrapped value available inside the if block. Int.init returns nil for text it can’t convert.

for text in ["27", "unknown"] {
    if let age = Int(text) {
        print("Age is \(age).")
    } else {
        print("Age is unavailable.")
    }
}

//: A guard statement leaves the current scope if binding fails. Use guard let name as shorthand for guard let name = name.
//: The unwrapped value is available after the guard.

/// Prints the name when one is available.
func printName(_ name: String?) {
    guard let name else {
        print("No name provided.")
        return
    }

    print(name)
}

printName("Stefan")
printName(nil)

//: Optional chaining stops at nil. Use ?? to supply a fallback where the fallback makes sense.

let languagesByPerson = ["Stefan": "Swift"]
print(languagesByPerson["Stefan"]?.uppercased() ?? "UNKNOWN") // SWIFT
print(languagesByPerson["Bob"]?.uppercased() ?? "UNKNOWN") // UNKNOWN

//: A postfix ! unwraps an optional and traps if it is nil. The prefix ! negates a Boolean.
//: A declaration such as String! is an implicitly unwrapped optional. Use it when a separate initialization step guarantees the value before use.

//: [Next](@next)
