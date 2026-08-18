import SwiftUI
import UIKit

struct OnboardingView: View {
    @AppStorage("isOnboarded") private var isOnboarded = false
    @AppStorage("firstName") private var savedFirstName = ""
    @AppStorage("lastName") private var savedLastName = ""
    @AppStorage("email") private var savedEmail = ""

    @State private var page = 0
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 24)

            BrandMark()

            Text("Welcome to Little Lemon")
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)

            Text("Tell us a little about yourself before you explore the menu.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            TabView(selection: $page) {
                onboardingPage(
                    title: "First name",
                    prompt: "What should we call you?",
                    text: $firstName,
                    contentType: .givenName,
                    keyboardType: .default
                )
                .tag(0)

                onboardingPage(
                    title: "Last name",
                    prompt: "Enter your last name",
                    text: $lastName,
                    contentType: .familyName,
                    keyboardType: .default
                )
                .tag(1)

                onboardingPage(
                    title: "Email",
                    prompt: "Enter your email address",
                    text: $email,
                    contentType: .emailAddress,
                    keyboardType: .emailAddress
                )
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .frame(height: 230)

            Button(action: advance) {
                Text(page == 2 ? "Get Started" : "Next")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(red: 0.29, green: 0.37, blue: 0.32))
            .disabled(!currentPageIsValid)
            .padding(.horizontal)

            Spacer()
        }
        .padding()
    }

    private func onboardingPage(
        title: String,
        prompt: String,
        text: Binding<String>,
        contentType: UITextContentType?,
        keyboardType: UIKeyboardType
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.title2.bold())

            TextField(prompt, text: text)
                .textInputAutocapitalization(keyboardType == .emailAddress ? .never : .words)
                .keyboardType(keyboardType)
                .textContentType(contentType)
                .autocorrectionDisabled(keyboardType == .emailAddress)
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(.horizontal, 8)
    }

    private var currentPageIsValid: Bool {
        switch page {
        case 0: return !firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case 1: return !lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        default: return email.contains("@") && email.contains(".")
        }
    }

    private func advance() {
        if page < 2 {
            withAnimation { page += 1 }
        } else {
            savedFirstName = firstName.trimmingCharacters(in: .whitespacesAndNewlines)
            savedLastName = lastName.trimmingCharacters(in: .whitespacesAndNewlines)
            savedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
            isOnboarded = true
        }
    }
}

struct BrandMark: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "leaf.circle.fill")
                .font(.system(size: 38))
                .foregroundStyle(Color(red: 0.29, green: 0.37, blue: 0.32))
            VStack(alignment: .leading, spacing: -2) {
                Text("LITTLE")
                    .font(.headline.weight(.black))
                Text("LEMON")
                    .font(.headline.weight(.black))
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Little Lemon")
    }
}
