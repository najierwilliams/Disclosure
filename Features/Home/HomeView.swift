#if canImport(SwiftUI)
import SwiftUI
import DisclosureCore

struct HomeView: View {
    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        List {
            Section("Featured Cases") {
                ForEach(viewModel.featuredCases) { item in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.title)
                            .font(.headline)
                        Text(item.summary)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section("Recent Reports") {
                ForEach(viewModel.recentReports) { report in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(report.location.displayName)
                        Text(report.description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            if let daily = viewModel.dailyActivity {
                Section("Daily Elevate") {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(daily.title)
                            .font(.headline)
                        Text(daily.prompt)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Disclosure")
        .task {
            await viewModel.load()
        }
    }
}
#endif
