import Foundation

public enum EvidenceType: String, Codable, Sendable, CaseIterable {
    case photo
    case video
    case audio
    case document
    case url
    case text
    case attachment
}

public struct Evidence: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var title: String
    public var type: EvidenceType
    public var summary: String
    public var fileURL: URL?
    public var provenance: Provenance
    public var trust: TrustMetadata
    public var createdAt: Date

    public init(
        id: UUID = UUID(),
        title: String,
        type: EvidenceType,
        summary: String,
        fileURL: URL? = nil,
        provenance: Provenance,
        trust: TrustMetadata,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.type = type
        self.summary = summary
        self.fileURL = fileURL
        self.provenance = provenance
        self.trust = trust
        self.createdAt = createdAt
    }
}
