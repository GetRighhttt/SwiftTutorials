import Dispatch

#if canImport(PlaygroundSupport)
import PlaygroundSupport
#endif

//: [Previous](@previous)
//: # Closures
//: A closure is a value that holds code you can pass to another function.

/// A student and their test score.
struct Student {
    let name: String
    let testScore: Int
}

let students = [
    Student(name: "Stefan", testScore: 100),
    Student(name: "Ayesha", testScore: 68),
    Student(name: "Shawn", testScore: 90),
    Student(name: "Zion", testScore: 80)
]

//: A closure’s type describes its parameters and return value. The in keyword separates the parameter list from the body.

let passed: (Student) -> Bool = { student in
    student.testScore >= 80
}

let passingStudents = students.filter(passed)
print(passingStudents.map(\.name)) // ["Stefan", "Shawn", "Zion"]

//: A trailing closure appears after the argument list. Swift lets you refer to inferred parameters by position using $0, $1, and so on.

let rankedStudents = students.sorted { $0.testScore > $1.testScore }
print(rankedStudents.map(\.name)) // ["Stefan", "Shawn", "Zion", "Ayesha"]

let greeting = { (name: String) -> String in
    "Hello, \(name)!"
}
print(greeting("Stefan")) // Hello, Stefan!

//: An escaping closure can run after the function returns. This example schedules a callback on the main queue.

/// Passes the sample words to the completion handler after a short delay.
func loadSampleWords(completion: @escaping @Sendable ([String]) -> Void) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
        completion(["Here", "They", "Go"])
    }
}

#if canImport(PlaygroundSupport)
PlaygroundPage.current.needsIndefiniteExecution = true
#endif

loadSampleWords { words in
    print(words.first ?? "No words") // Here

    #if canImport(PlaygroundSupport)
    DispatchQueue.main.async {
        PlaygroundPage.current.finishExecution()
    }
    #endif
}

//: [Next](@next)
