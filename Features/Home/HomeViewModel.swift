#if canImport(SwiftUI)
import Foundation
import Observation
import DisclosureCore

@MainActor
@Observable
final class HomeViewModel {
    private let repositories: RepositoryContainer

    var featuredCases: [DisclosureCase] = []
    var recentReports: [Report] = []
    var dailyActivity: ElevateActivity?

    init(repositories: RepositoryContainer) {
        self.repositories = repositories
    }

    func load() async {
        async let cases = repositories.caseRepository.featuredCases()
        async let reports = repositories.reportRepository.recentReports()
        async let activity = repositories.elevateRepository.dailyActivity()

        featuredCases = await cases
        recentReports = await reports
        dailyActivity = await activity
    }
}
#endif
