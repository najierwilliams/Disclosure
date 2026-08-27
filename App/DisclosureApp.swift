#if canImport(SwiftUI)
import SwiftUI
import DisclosureCore

@main
struct DisclosureApp: App {
    private let repositories = RepositoryContainer.mock

    var body: some Scene {
        WindowGroup {
            RootTabView(repositories: repositories)
        }
    }
}
#endif
