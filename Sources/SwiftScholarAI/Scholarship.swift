import Foundation

public struct Scholarship: Identifiable, Codable {
    public let id: UUID
    public let title: String
    public let provider: String
    public let amount: Double
    public let currency: String
    public let deadline: Date
    public let isFullyFunded: Bool
    public let matchScore: Int
    public let description: String
    
    public init(id: UUID = UUID(), title: String, provider: String, amount: Double, currency: String = "USD", deadline: Date, isFullyFunded: Bool, matchScore: Int, description: String) {
        self.id = id
        self.title = title
        self.provider = provider
        self.amount = amount
        self.currency = currency
        self.deadline = deadline
        self.isFullyFunded = isFullyFunded
        self.matchScore = matchScore
        self.description = description
    }
}
