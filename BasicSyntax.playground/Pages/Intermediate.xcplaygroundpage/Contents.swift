//: [Previous](@previous)
//: # Collections and control flow
//: ## Arrays
//: Arrays keep elements in order. The first index is zero. Use a known valid index or use first when the array might be empty.

let numbers = [1, 4, 5, 2, 1, 8, 10]
print(numbers[0]) // 1

var ages: [Int] = []
ages.append(27)

let allNumbers = numbers + ages
print(allNumbers) // [1, 4, 5, 2, 1, 8, 10, 27]

//: ## Dictionaries and sets
//: A dictionary looks up values by key and returns an optional. Sort the keys if you need a predictable display order.

let languagesByPerson = ["Stefan": "Swift", "Bob": "Kotlin"]
print(languagesByPerson["Stefan", default: "Unknown"]) // Swift
print(languagesByPerson["Ayesha"] ?? "Unknown") // Unknown
print(languagesByPerson.keys.sorted()) // ["Bob", "Stefan"]

//: A set stores unique elements without a defined order.

let languages: Set<String> = ["Swift", "Kotlin", "Swift"]
print(languages.count) // 2
print(languages.contains("Swift")) // true

//: ## Conditions
//: Use if, else if, and else to choose which block runs. The && operator requires both conditions to be true.

for (score, isSubmitted) in [(85, true), (65, true), (85, false)] {
    let result = if isSubmitted && score >= 70 {
        "Passed"
    } else if isSubmitted {
        "Try again"
    } else {
        "Pending"
    }

    print(result) // Passed, Try again, Pending
}

//: ## Loops
//: A closed range includes both ends. A half-open range excludes its upper bound.

for number in 1...3 {
    print(number) // 1, 2, 3
}

for number in 1..<3 {
    print(number) // 1, 2
}

for _ in 1...3 {
    print("Ready")
}

let songs = ["Broke", "Here", "Collection"]
for song in songs {
    print(song)
}

var counter = 0
while counter < 4 {
    print(counter) // 0, 1, 2, 3
    counter += 1
}

//: ## Switch
//: A switch covers every possible value. Cases finish without a break after their statements run.
//: Both if and switch can produce a value when each branch is a single expression.

switch numbers.count {
case 0:
    print("Empty")
case 1:
    print("One number")
default:
    print("Multiple numbers")
}

//: [Next](@next)
