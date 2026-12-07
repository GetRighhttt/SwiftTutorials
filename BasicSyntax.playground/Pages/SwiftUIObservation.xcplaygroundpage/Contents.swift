//: [Previous](@previous)
//: # SwiftUI Observation
//: On iOS 17 and later, use @Observable for a model whose property changes should update SwiftUI views.
//: A view tracks the observable properties it reads while building its body.

import Observation
import SwiftUI

#if canImport(PlaygroundSupport)
import PlaygroundSupport
#endif

/// The learner’s current topic and completed lesson count.
@Observable
final class StudyProgress {
    var topic = "Swift"
    private(set) var lessonsCompleted = 0

    /// Adds one completed lesson.
    func completeLesson() {
        lessonsCompleted += 1
    }
}

//: The parent uses @State to own the model for the view’s lifetime.

/// A form for naming a topic and recording completed lessons.
struct StudyProgressView: View {
    @State private var progress = StudyProgress()

    var body: some View {
        Form {
            TopicField(progress: progress)
            Text("Lessons completed: \(progress.lessonsCompleted)")
            Button("Complete a lesson") {
                progress.completeLesson()
            }
        }
    }
}

//: The child uses @Bindable to get a two-way binding for the text field. A child that only reads an observable model can use an ordinary property.

/// A text field that edits the shared study topic.
struct TopicField: View {
    @Bindable var progress: StudyProgress

    var body: some View {
        TextField("Study topic", text: $progress.topic)
    }
}

//: Show the live view, edit the topic, and tap the button. The text field updates the shared model and the count changes after each tap.

#if canImport(PlaygroundSupport)
PlaygroundPage.current.setLiveView(StudyProgressView())
#else
let progress = StudyProgress()
progress.topic = "Observation"
progress.completeLesson()
print(progress.topic, progress.lessonsCompleted) // Observation 1
#endif
