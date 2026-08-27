#if canImport(SwiftUI)
import SwiftUI

struct ProfileView: View {
    @State private var viewModel: ProfileViewModel

    init(viewModel: ProfileViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        List {
            if let user = viewModel.user {
                Section("Profile") {
                    Text(user.displayName)
                        .font(.headline)
                    Text(user.bio)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Section("Activity") {
                    Text("Saved cases: \(user.savedCaseIDs.count)")
                    Text("Saved evidence: \(user.savedEvidenceIDs.count)")
                    Text("Submitted reports: \(user.submittedReportIDs.count)")
                }
            }
        }
        .navigationTitle("Profile")
        .task {
            await viewModel.load()
        }
    }
}
#endif
