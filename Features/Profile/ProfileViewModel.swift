#if canImport(SwiftUI)
import Foundation
import Observation
import DisclosureCore

@MainActor
@Observable
final class ProfileViewModel {
    private let repositories: RepositoryContainer

    var user: UserProfile?

    init(repositories: RepositoryContainer) {
        self.repositories = repositories
    }

    func load() async {
        user = await repositories.userRepository.currentUser()
    }
}
#endif
