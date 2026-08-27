#if canImport(SwiftUI)
import SwiftUI

struct ElevateView: View {
    @State private var viewModel: ElevateViewModel

    init(viewModel: ElevateViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        List(viewModel.activities) { activity in
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.title)
                    .font(.headline)
                Text(activity.prompt)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Elevate")
        .task {
            await viewModel.load()
        }
    }
}
#endif
