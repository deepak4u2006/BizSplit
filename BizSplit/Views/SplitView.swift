import SwiftUI
struct SplitView: View {
    @State private var expenses: [Expense] = [
        Expense(title: "Team lunch", total: 124.50, members: 4),
        Expense(title: "Taxi", total: 36, members: 3),
    ]
    var body: some View {
        NavigationStack {
            List(expenses) { e in
                VStack(alignment: .leading) {
                    Text(e.title).font(.headline)
                    Text("€\(e.perPerson) each · \(e.members) people").font(.caption)
                }
            }.navigationTitle("BizSplit")
        }
    }
}
