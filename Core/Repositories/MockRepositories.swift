import Foundation

public struct RepositoryContainer: Sendable {
    public var caseRepository: any CaseRepository
    public var reportRepository: any ReportRepository
    public var evidenceRepository: any EvidenceRepository
    public var elevateRepository: any ElevateRepository
    public var userRepository: any UserRepository

    public init(
        caseRepository: any CaseRepository,
        reportRepository: any ReportRepository,
        evidenceRepository: any EvidenceRepository,
        elevateRepository: any ElevateRepository,
        userRepository: any UserRepository
    ) {
        self.caseRepository = caseRepository
        self.reportRepository = reportRepository
        self.evidenceRepository = evidenceRepository
        self.elevateRepository = elevateRepository
        self.userRepository = userRepository
    }

    public static let mock = RepositoryContainer(
        caseRepository: MockCaseRepository(),
        reportRepository: MockReportRepository(),
        evidenceRepository: MockEvidenceRepository(),
        elevateRepository: MockElevateRepository(),
        userRepository: MockUserRepository()
    )
}

public actor MockCaseRepository: CaseRepository {
    private var cases: [DisclosureCase] = MockData.cases

    public init() {}

    public func featuredCases() async -> [DisclosureCase] {
        Array(cases.prefix(3))
    }

    public func allCases() async -> [DisclosureCase] {
        cases
    }

    public func caseDetails(id: UUID) async -> DisclosureCase? {
        cases.first(where: { $0.id == id })
    }
}

public actor MockReportRepository: ReportRepository {
    private var reports: [Report] = MockData.reports

    public init() {}

    public func recentReports() async -> [Report] {
        reports.sorted { $0.reportedAt > $1.reportedAt }
    }

    public func submit(report: Report) async {
        reports.insert(report, at: 0)
    }
}

public actor MockEvidenceRepository: EvidenceRepository {
    private var evidence: [Evidence] = MockData.evidence

    public init() {}

    public func allEvidence() async -> [Evidence] {
        evidence
    }

    public func evidence(id: UUID) async -> Evidence? {
        evidence.first(where: { $0.id == id })
    }
}

public actor MockElevateRepository: ElevateRepository {
    private var activities: [ElevateActivity] = MockData.elevateActivities

    public init() {}

    public func dailyActivity() async -> ElevateActivity? {
        activities.first
    }

    public func allActivities() async -> [ElevateActivity] {
        activities
    }
}

public actor MockUserRepository: UserRepository {
    private var user: UserProfile = MockData.user

    public init() {}

    public func currentUser() async -> UserProfile {
        user
    }
}
