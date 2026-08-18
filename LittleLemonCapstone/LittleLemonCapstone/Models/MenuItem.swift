import Foundation

struct MenuItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let price: Double
    let category: String
    let symbol: String

    static let sampleItems: [MenuItem] = [
        MenuItem(title: "Greek Salad", description: "Fresh greens, tomatoes, olives, cucumber and feta.", price: 12.99, category: "Starters", symbol: "leaf.fill"),
        MenuItem(title: "Bruschetta", description: "Grilled bread with tomato, garlic, olive oil and herbs.", price: 7.99, category: "Starters", symbol: "takeoutbag.and.cup.and.straw.fill"),
        MenuItem(title: "Grilled Fish", description: "Seasoned grilled fish served with a bright lemon finish.", price: 20.00, category: "Mains", symbol: "fish.fill"),
        MenuItem(title: "Lemon Chicken", description: "Roasted chicken with herbs, lemon and seasonal vegetables.", price: 18.50, category: "Mains", symbol: "fork.knife"),
        MenuItem(title: "Lemon Dessert", description: "A light citrus dessert inspired by the Little Lemon kitchen.", price: 8.50, category: "Desserts", symbol: "birthday.cake.fill"),
        MenuItem(title: "Baklava", description: "Layers of pastry, nuts and honey syrup.", price: 7.25, category: "Desserts", symbol: "square.stack.3d.up.fill")
    ]
}
