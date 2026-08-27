import Foundation

public struct UserProfile: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var displayName: String
    public var bio: String
    public var savedCaseIDs: [UUID]
    public var savedEvidenceIDs: [UUID]
    public var submittedReportIDs: [UUID]
    public var elevateActivityIDs: [UUID]
    public var reputationScore: Int
    public var isProfilePublic: Bool

    public init(
        id: UUID = UUID(),
        displayName: String,
        bio: String,
        savedCaseIDs: [UUID] = [],
        savedEvidenceIDs: [UUID] = [],
        submittedReportIDs: [UUID] = [],
        elevateActivityIDs: [UUID] = [],
        reputationScore: Int = 0,
        isProfilePublic: Bool = false
    ) {
        self.id = id
        self.displayName = displayName
        self.bio = bio
        self.savedCaseIDs = savedCaseIDs
        self.savedEvidenceIDs = savedEvidenceIDs
        self.submittedReportIDs = submittedReportIDs
        self.elevateActivityIDs = elevateActivityIDs
        self.reputationScore = reputationScore
        self.isProfilePublic = isProfilePublic
    }
}
