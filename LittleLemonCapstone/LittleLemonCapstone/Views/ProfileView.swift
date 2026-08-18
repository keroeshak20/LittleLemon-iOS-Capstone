import SwiftUI

struct ProfileView: View {
    @Environment(\.dismiss) private var dismiss

    @AppStorage("isOnboarded") private var isOnboarded = false
    @AppStorage("firstName") private var savedFirstName = ""
    @AppStorage("lastName") private var savedLastName = ""
    @AppStorage("email") private var savedEmail = ""

    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var showSavedAlert = false

    var body: some View {
        Form {
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 10) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 74))
                            .foregroundStyle(Color(red: 0.29, green: 0.37, blue: 0.32))
                        Text("Personal information")
                            .font(.headline)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }

            Section("Profile") {
                TextField("First name", text: $firstName)
                    .textContentType(.givenName)
                TextField("Last name", text: $lastName)
                    .textContentType(.familyName)
                TextField("Email", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }

            Section {
                Button("Save Changes") {
                    saveProfile()
                }
                .disabled(firstName.trimmingCharacters(in: .whitespaces).isEmpty ||
                          lastName.trimmingCharacters(in: .whitespaces).isEmpty ||
                          !email.contains("@"))

                Button("Log out", role: .destructive) {
                    logOut()
                }
            }
        }
        .navigationTitle("Profile")
        .onAppear {
            firstName = savedFirstName
            lastName = savedLastName
            email = savedEmail
        }
        .alert("Saved", isPresented: $showSavedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Your profile changes have been saved.")
        }
    }

    private func saveProfile() {
        savedFirstName = firstName.trimmingCharacters(in: .whitespacesAndNewlines)
        savedLastName = lastName.trimmingCharacters(in: .whitespacesAndNewlines)
        savedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        showSavedAlert = true
    }

    private func logOut() {
        savedFirstName = ""
        savedLastName = ""
        savedEmail = ""
        isOnboarded = false
        dismiss()
    }
}
