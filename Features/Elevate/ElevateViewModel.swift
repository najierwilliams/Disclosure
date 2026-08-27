#if canImport(SwiftUI)
import Foundation
import Observation
import DisclosureCore

@MainActor
@Observable
final class ElevateViewModel {
    private let repositories: RepositoryContainer

    var activities: [ElevateActivity] = []

    init(repositories: RepositoryContainer) {
        self.repositories = repositories
    }

    func load() async {
        activities = await repositories.elevateRepository.allActivities()
    }
}
#endif
