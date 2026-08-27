#if canImport(SwiftUI)
import SwiftUI
import DisclosureCore

struct RootTabView: View {
    let repositories: RepositoryContainer

    var body: some View {
        TabView {
            NavigationStack {
                HomeView(viewModel: HomeViewModel(repositories: repositories))
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            NavigationStack {
                ExploreView(viewModel: ExploreViewModel(repositories: repositories))
            }
            .tabItem {
                Label("Explore", systemImage: "sparkles.magnifyingglass")
            }

            NavigationStack {
                ReportView(viewModel: ReportViewModel(repositories: repositories))
            }
            .tabItem {
                Label("Report", systemImage: "square.and.pencil")
            }

            NavigationStack {
                ElevateView(viewModel: ElevateViewModel(repositories: repositories))
            }
            .tabItem {
                Label("Elevate", systemImage: "figure.mind.and.body")
            }

            NavigationStack {
                ProfileView(viewModel: ProfileViewModel(repositories: repositories))
            }
            .tabItem {
                Label("Profile", systemImage: "person.crop.circle")
            }
        }
    }
}
#endif
