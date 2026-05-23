import Foundation

struct Expense: Identifiable, Sendable {
    let id: UUID
    let title: String
    let total: Decimal
    let members: Int
    var perPerson: Decimal { total / Decimal(members) }

    init(id: UUID = UUID(), title: String, total: Decimal, members: Int) {
        self.id = id
        self.title = title
        self.total = total
        self.members = members
    }
}
