//: # Beginner
//: ## Constants and variables
//: Use `let` for a value you won’t reassign and `var` for one you will.
//: Swift infers the type from an initializer. Add a type annotation when it clarifies the example or changes the inferred type.

let firstName = "Stefan"
let lastName = "Bayne"
var age = 27
age += 1

//: ## String interpolation
//: Put an expression inside `\(...)` to include its value in a string.

print("\(firstName) \(lastName) is \(age).") // Stefan Bayne is 28.

//: An integer literal usually becomes an Int and a floating-point literal usually becomes a Double.

let score = 55
let average = 87.5
let temperature: Float = 98.6
let isFinished = false

print(score, average, temperature, isFinished)

//: ## Operators
//: Swift supports arithmetic, comparison, and logical operators. Integer division discards the fractional part.

var total = 20
total += 10
total -= 5
total *= 10
total /= 2

print(total) // 125
print(total % 10) // 5
print(total > 10) // true
print(total == 10) // false
print(total != 10) // true
print(!isFinished) // true

//: [Next](@next)
