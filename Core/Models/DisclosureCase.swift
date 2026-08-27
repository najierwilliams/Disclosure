import Foundation

public enum CaseStatus: String, Codable, Sendable, CaseIterable {
    case unverified
    case underReview
    case corroborated
    case explained
    case unresolved
}

public struct TimelineEvent: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var occurredAt: Date
    public var title: String
    public var details: String
    public var classification: ContentClassification

    public init(
        id: UUID = UUID(),
        occurredAt: Date,
        title: String,
        details: String,
        classification: ContentClassification
    ) {
        self.id = id
        self.occurredAt = occurredAt
        self.title = title
        self.details = details
        self.classification = classification
    }
}

public struct CaseAnalysis: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var author: String
    public var isAI: Bool
    public var summary: String
    public var createdAt: Date

    public init(
        id: UUID = UUID(),
        author: String,
        isAI: Bool,
        summary: String,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.author = author
        self.isAI = isAI
        self.summary = summary
        self.createdAt = createdAt
    }
}

public struct DisclosureCase: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var title: String
    public var summary: String
    public var status: CaseStatus
    public var reportIDs: [UUID]
    public var evidenceIDs: [UUID]
    public var relatedCaseIDs: [UUID]
    public var sourceLinks: [URL]
    public var timeline: [TimelineEvent]
    public var analyses: [CaseAnalysis]
    public var trust: TrustMetadata
    public var createdAt: Date

    public init(
        id: UUID = UUID(),
        title: String,
        summary: String,
        status: CaseStatus,
        reportIDs: [UUID] = [],
        evidenceIDs: [UUID] = [],
        relatedCaseIDs: [UUID] = [],
        sourceLinks: [URL] = [],
        timeline: [TimelineEvent] = [],
        analyses: [CaseAnalysis] = [],
        trust: TrustMetadata,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.summary = summary
        self.status = status
        self.reportIDs = reportIDs
        self.evidenceIDs = evidenceIDs
        self.relatedCaseIDs = relatedCaseIDs
        self.sourceLinks = sourceLinks
        self.timeline = timeline
        self.analyses = analyses
        self.trust = trust
        self.createdAt = createdAt
    }
}
