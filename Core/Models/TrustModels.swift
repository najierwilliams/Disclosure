import Foundation

public enum ContentClassification: String, Codable, Sendable, CaseIterable {
    case userClaim
    case verifiedFact
    case expertAnalysis
    case aiGeneratedAnalysis
    case communitySpeculation
    case unknown
}

public enum VerificationStatus: String, Codable, Sendable, CaseIterable {
    case unverified
    case underReview
    case corroborated
    case explained
    case unresolved
}

public enum ModerationStatus: String, Codable, Sendable, CaseIterable {
    case pending
    case approved
    case flagged
    case removed
}

public struct Provenance: Codable, Equatable, Sendable {
    public var sourceName: String
    public var originalURL: URL?
    public var uploadedAt: Date
    public var submittedByUserID: UUID?
    public var evidenceHash: String?

    public init(
        sourceName: String,
        originalURL: URL? = nil,
        uploadedAt: Date = Date(),
        submittedByUserID: UUID? = nil,
        evidenceHash: String? = nil
    ) {
        self.sourceName = sourceName
        self.originalURL = originalURL
        self.uploadedAt = uploadedAt
        self.submittedByUserID = submittedByUserID
        self.evidenceHash = evidenceHash
    }
}

public struct TrustMetadata: Codable, Equatable, Sendable {
    public var classification: ContentClassification
    public var verificationStatus: VerificationStatus
    public var analystNotes: String?
    public var aiAnalysisSummary: String?
    public var communityNotes: String?
    public var confidenceLevel: Double?

    public init(
        classification: ContentClassification,
        verificationStatus: VerificationStatus,
        analystNotes: String? = nil,
        aiAnalysisSummary: String? = nil,
        communityNotes: String? = nil,
        confidenceLevel: Double? = nil
    ) {
        self.classification = classification
        self.verificationStatus = verificationStatus
        self.analystNotes = analystNotes
        self.aiAnalysisSummary = aiAnalysisSummary
        self.communityNotes = communityNotes
        self.confidenceLevel = confidenceLevel
    }
}
