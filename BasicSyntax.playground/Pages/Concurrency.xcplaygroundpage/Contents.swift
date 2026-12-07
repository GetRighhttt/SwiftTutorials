//: [Previous](@previous)
//: # Concurrency
//: Mark a function async when its caller must be able to suspend. Use await where the call may suspend.
//: An actor isolates mutable state. Other tasks can access that state through the actor’s methods.

#if canImport(PlaygroundSupport)
import PlaygroundSupport
#endif

/// A counter that serializes access to its mutable state.
actor Counter {
    private var count = 0

    /// Increases the counter by one.
    func increment() {
        count += 1
    }

    /// Returns the current count.
    func value() -> Int {
        count
    }
}

/// Runs two child tasks and prints the count after both finish.
func runCounterExample() async {
    let counter = Counter()

    async let firstIncrement: Void = counter.increment()
    async let secondIncrement: Void = counter.increment()
    _ = await (firstIncrement, secondIncrement)

    let count = await counter.value()
    print(count) // 2
}

//: Task starts asynchronous work from the playground. Inside the example, async let starts child tasks and await joins them before reading the result.
//: In app code, keep related operations together when actor state must stay consistent. Another task can run on an actor while its current work is suspended.

#if canImport(PlaygroundSupport)
PlaygroundPage.current.needsIndefiniteExecution = true

Task { @MainActor in
    await runCounterExample()
    PlaygroundPage.current.finishExecution()
}
#else
await runCounterExample()
#endif

//: [Next](@next)
