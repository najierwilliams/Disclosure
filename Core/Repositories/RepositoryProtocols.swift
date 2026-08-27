import Foundation

public protocol CaseRepository: Sendable {
    func featuredCases() async -> [DisclosureCase]
    func allCases() async -> [DisclosureCase]
    func caseDetails(id: UUID) async -> DisclosureCase?
}

public protocol ReportRepository: Sendable {
    func recentReports() async -> [Report]
    func submit(report: Report) async
}

public protocol EvidenceRepository: Sendable {
    func allEvidence() async -> [Evidence]
    func evidence(id: UUID) async -> Evidence?
}

public protocol ElevateRepository: Sendable {
    func dailyActivity() async -> ElevateActivity?
    func allActivities() async -> [ElevateActivity]
}

public protocol UserRepository: Sendable {
    func currentUser() async -> UserProfile
}
