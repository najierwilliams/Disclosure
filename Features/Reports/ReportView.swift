#if canImport(SwiftUI)
import SwiftUI

struct ReportView: View {
    @State private var viewModel: ReportViewModel

    init(viewModel: ReportViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        List {
            Section("Guided Report") {
                ForEach(viewModel.draftFields) { field in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(field.key.capitalized)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(field.value.isEmpty ? "Pending input" : field.value)
                    }
                }
            }

            Section {
                Text("Reports can be submitted anonymously and location can be approximate to protect privacy.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Report")
    }
}
#endif
