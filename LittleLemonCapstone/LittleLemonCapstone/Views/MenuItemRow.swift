import SwiftUI

struct MenuItemRow: View {
    let item: MenuItem

    var body: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(item.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                Text(item.price, format: .currency(code: "USD"))
                    .font(.subheadline.bold())
                    .foregroundStyle(Color(red: 0.29, green: 0.37, blue: 0.32))
            }

            Spacer(minLength: 8)

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.secondarySystemBackground))
                Image(systemName: item.symbol)
                    .font(.system(size: 30))
                    .foregroundStyle(Color(red: 0.29, green: 0.37, blue: 0.32))
            }
            .frame(width: 82, height: 82)
        }
        .padding()
    }
}

struct MenuItemDetailView: View {
    let item: MenuItem

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color(.secondarySystemBackground))
                    Image(systemName: item.symbol)
                        .font(.system(size: 80))
                        .foregroundStyle(Color(red: 0.29, green: 0.37, blue: 0.32))
                }
                .frame(height: 260)

                VStack(alignment: .leading, spacing: 12) {
                    Text(item.title)
                        .font(.largeTitle.bold())
                    Text(item.category)
                        .font(.subheadline.bold())
                        .foregroundStyle(.secondary)
                    Text(item.description)
                        .font(.body)
                    Text(item.price, format: .currency(code: "USD"))
                        .font(.title2.bold())
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
        }
        .navigationTitle("Menu Item")
        .navigationBarTitleDisplayMode(.inline)
    }
}
