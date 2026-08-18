import SwiftUI

struct HomeView: View {
    private let categories = ["All", "Starters", "Mains", "Desserts"]
    private let menuItems = MenuItem.sampleItems

    @State private var selectedCategory = "All"
    @State private var searchText = ""

    var filteredItems: [MenuItem] {
        menuItems.filter { item in
            let categoryMatches = selectedCategory == "All" || item.category == selectedCategory
            let trimmedSearch = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            let searchMatches = trimmedSearch.isEmpty ||
                item.title.localizedCaseInsensitiveContains(trimmedSearch) ||
                item.description.localizedCaseInsensitiveContains(trimmedSearch)
            return categoryMatches && searchMatches
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                hero
                menuBreakdown
                foodMenuList
            }
        }
        .background(Color(.systemBackground))
        .navigationBarHidden(true)
    }

    private var header: some View {
        HStack {
            BrandMark()
            Spacer()
            NavigationLink(destination: ProfileView()) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(Color(red: 0.29, green: 0.37, blue: 0.32))
                    .accessibilityLabel("Profile")
            }
        }
        .padding()
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Little Lemon")
                .font(.largeTitle.bold())
                .foregroundStyle(Color(red: 0.96, green: 0.80, blue: 0.25))

            Text("Chicago")
                .font(.title2.bold())
                .foregroundStyle(.white)

            Text("We are a family-owned Mediterranean restaurant focused on traditional recipes served with a modern twist.")
                .foregroundStyle(.white)

            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("Search menu", text: $searchText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            .padding(12)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .padding()
        .background(Color(red: 0.29, green: 0.37, blue: 0.32))
    }

    private var menuBreakdown: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("ORDER FOR DELIVERY!")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(categories, id: \.self) { category in
                        Button(category) {
                            selectedCategory = category
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(selectedCategory == category ? Color(red: 0.29, green: 0.37, blue: 0.32) : Color(.systemGray5))
                        .foregroundStyle(selectedCategory == category ? .white : .primary)
                    }
                }
            }
        }
        .padding()
    }

    private var foodMenuList: some View {
        LazyVStack(alignment: .leading, spacing: 0) {
            Text("Food Menu")
                .font(.title2.bold())
                .padding(.horizontal)
                .padding(.bottom, 6)

            Divider()

            if filteredItems.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "fork.knife")
                        .font(.largeTitle)
                    Text("No menu items")
                        .font(.headline)
                    Text("Try another search or category.")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
            } else {
                ForEach(filteredItems) { item in
                    NavigationLink(destination: MenuItemDetailView(item: item)) {
                        MenuItemRow(item: item)
                    }
                    .buttonStyle(.plain)
                    Divider().padding(.leading)
                }
            }
        }
        .padding(.bottom, 24)
    }
}
