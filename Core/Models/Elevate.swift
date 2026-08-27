import Foundation

public enum ElevateCategory: String, Codable, Sendable, CaseIterable {
    case meditation
    case breathwork
    case gratitude
    case journaling
    case mindfulness
    case nature
    case kindness
    case learning
    case communityChallenge
}

public struct ElevateActivity: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var title: String
    public var category: ElevateCategory
    public var durationMinutes: Int
    public var prompt: String
    public var createdAt: Date

    public init(
        id: UUID = UUID(),
        title: String,
        category: ElevateCategory,
        durationMinutes: Int,
        prompt: String,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.category = category
        self.durationMinutes = durationMinutes
        self.prompt = prompt
        self.createdAt = createdAt
    }
}
