//: [Previous](@previous)
//: # Properties
//: A stored property holds a value. A computed property calculates a value when it is read.
//: The willSet observer runs before a new value is stored and sees newValue. The didSet observer runs afterward and sees oldValue.

/// A height measurement in inches.
struct Height {
    /// The number of inches in one foot.
    static let inchesPerFoot = 12

    /// The stored height in inches.
    var inches: Int {
        willSet {
            print("Changing from \(inches) to \(newValue) inches.")
        }
        didSet {
            print("Changed from \(oldValue) to \(inches) inches.")
        }
    }

    /// The height as feet and remaining inches.
    var description: String {
        let feet = inches / Self.inchesPerFoot
        let remainingInches = inches % Self.inchesPerFoot
        return "\(feet) ft \(remainingInches) in"
    }
}

var height = Height(inches: 70)
height.inches = 72
print(height.description) // 6 ft 0 in

//: Use private for an implementation detail. Use private(set) when callers need to read a value and the type should control how it changes.

/// A count that increases through recordVisit().
struct VisitCounter {
    private(set) var count = 0

    /// Adds one visit.
    mutating func recordVisit() {
        count += 1
    }
}

var visits = VisitCounter()
visits.recordVisit()
print(visits.count) // 1

//: [Next](@next)
