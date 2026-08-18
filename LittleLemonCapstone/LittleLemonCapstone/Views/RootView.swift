import SwiftUI

struct RootView: View {
    @AppStorage("isOnboarded") private var isOnboarded = false

    var body: some View {
        Group {
            if isOnboarded {
                NavigationStack {
                    HomeView()
                }
            } else {
                OnboardingView()
            }
        }
        .animation(.easeInOut, value: isOnboarded)
    }
}
