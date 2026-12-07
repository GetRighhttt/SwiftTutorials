//: [Previous](@previous)
//: # Functions
//: Use a verb for a function that performs an action. Omit the return type when there’s no result to use.

/// Prints a greeting for the given name.
func greet(_ name: String) {
    print("Hello, \(name)!")
}

greet("Stefan") // Hello, Stefan!

//: An argument label describes the value at the call site. The parameter name is used inside the function.
//: The underscore in greet removes its argument label. Functions with a single expression can omit return.

/// Returns the greeting in the requested style.
func greeting(for name: String, isFormal: Bool = false) -> String {
    if isFormal {
        return "Good day, \(name)."
    }

    return "Hi, \(name)!"
}

print(greeting(for: "Stefan")) // Hi, Stefan!
print(greeting(for: "Stefan", isFormal: true)) // Good day, Stefan.

/// Returns the number of seconds in the given number of minutes.
func seconds(in minutes: Int) -> Int {
    minutes * 60
}

print(seconds(in: 2)) // 120

//: [Next](@next)
