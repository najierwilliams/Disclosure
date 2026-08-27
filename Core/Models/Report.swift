import Foundation

public enum LocationPrecision: String, Codable, Sendable, CaseIterable {
    case precise
    case approximate
    case hidden
}

public struct ReportLocation: Codable, Equatable, Sendable {
    public var latitude: Double?
    public var longitude: Double?
    public var displayName: String
    public var precision: LocationPrecision

    public init(
        latitude: Double? = nil,
        longitude: Double? = nil,
        displayName: String,
        precision: LocationPrecision = .approximate
    ) {
        self.latitude = latitude
        self.longitude = longitude
        self.displayName = displayName
        self.precision = precision
    }
}

public struct ReportField: Identifiable, Codable, Equatable, Sendable {
    public var id: String { key }
    public var key: String
    public var value: String

    public init(key: String, value: String) {
        self.key = key
        self.value = value
    }
}

public struct Report: Identifiable, Codable, Equatable, Sendable {
    public var id: UUID
    public var observedAt: Date
    public var reportedAt: Date
    public var location: ReportLocation
    public var description: String
    public var duration: String?
    public var direction: String?
    public var estimatedAltitude: String?
    public var numberOfWitnesses: Int?
    public var weatherConditions: String?
    public var nearbyAircraft: String?
    public var evidenceIDs: [UUID]
    public var externalLinks: [URL]
    public var additionalFields: [ReportField]
    public var allowPublicPublishing: Bool
    public var anonymousSubmission: Bool
    public var trust: TrustMetadata

    public init(
        id: UUID = UUID(),
        observedAt: Date,
        reportedAt: Date = Date(),
        location: ReportLocation,
        description: String,
        duration: String? = nil,
        direction: String? = nil,
        estimatedAltitude: String? = nil,
        numberOfWitnesses: Int? = nil,
        weatherConditions: String? = nil,
        nearbyAircraft: String? = nil,
        evidenceIDs: [UUID] = [],
        externalLinks: [URL] = [],
        additionalFields: [ReportField] = [],
        allowPublicPublishing: Bool = false,
        anonymousSubmission: Bool = true,
        trust: TrustMetadata
    ) {
        self.id = id
        self.observedAt = observedAt
        self.reportedAt = reportedAt
        self.location = location
        self.description = description
        self.duration = duration
        self.direction = direction
        self.estimatedAltitude = estimatedAltitude
        self.numberOfWitnesses = numberOfWitnesses
        self.weatherConditions = weatherConditions
        self.nearbyAircraft = nearbyAircraft
        self.evidenceIDs = evidenceIDs
        self.externalLinks = externalLinks
        self.additionalFields = additionalFields
        self.allowPublicPublishing = allowPublicPublishing
        self.anonymousSubmission = anonymousSubmission
        self.trust = trust
    }
}
