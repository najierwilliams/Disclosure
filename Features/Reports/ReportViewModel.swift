#if canImport(SwiftUI)
import Foundation
import Observation
import DisclosureCore

@MainActor
@Observable
final class ReportViewModel {
    private let repositories: RepositoryContainer

    var draftFields: [ReportField] = [
        ReportField(key: "date", value: ""),
        ReportField(key: "time", value: ""),
        ReportField(key: "location", value: ""),
        ReportField(key: "description", value: "")
    ]

    init(repositories: RepositoryContainer) {
        self.repositories = repositories
    }

    func submitDraftExample() async {
        let trust = TrustMetadata(classification: .userClaim, verificationStatus: .unverified)
        let report = Report(
            observedAt: Date(),
            location: ReportLocation(displayName: "Draft location", precision: .hidden),
            description: "Draft report",
            additionalFields: draftFields,
            trust: trust
        )
        await repositories.reportRepository.submit(report: report)
    }
}
#endif
