#if canImport(SwiftUI)
import Foundation
import Observation
import DisclosureCore

@MainActor
@Observable
final class ExploreViewModel {
    private let repositories: RepositoryContainer

    var cases: [DisclosureCase] = []

    init(repositories: RepositoryContainer) {
        self.repositories = repositories
    }

    func load() async {
        cases = await repositories.caseRepository.allCases()
    }
}
#endif
