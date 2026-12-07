//: [Previous](@previous)
//: # Error handling
//: Use an optional for a missing value. Use a thrown error when callers need to distinguish the reasons an operation failed.

/// An error encountered when reading a score.
enum ScoreError: Error {
    case invalidNumber
    case outOfRange(Int)
}

/// Reads a score from 0 through 100.
/// - Throws: ScoreError when the text contains an invalid or out-of-range score.
func score(from text: String) throws -> Int {
    guard let score = Int(text) else {
        throw ScoreError.invalidNumber
    }

    guard (0...100).contains(score) else {
        throw ScoreError.outOfRange(score)
    }

    return score
}

//: Use try at the call site. Handle errors with do and catch or let them propagate from a throwing function.

for text in ["90", "unknown", "120"] {
    do {
        let value = try score(from: text)
        print("Score: \(value)")
    } catch ScoreError.invalidNumber {
        print("Enter a whole number.")
    } catch ScoreError.outOfRange(let value) {
        print("\(value) is outside 0 through 100.")
    } catch {
        print("Couldn’t read the score: \(error)")
    }
}

//: Use try? when every failure should become nil. Use defer for cleanup that runs when the current scope exits.

//: [Next](@next)
