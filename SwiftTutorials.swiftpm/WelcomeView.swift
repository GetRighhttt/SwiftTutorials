import SwiftUI

/// The starter screen for the SwiftUI app.
struct WelcomeView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(Color.accentColor)
                .accessibilityHidden(true)
            Text("Hello, world!")
        }
    }
}
