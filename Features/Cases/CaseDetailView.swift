#if canImport(SwiftUI)
import SwiftUI
import DisclosureCore

struct CaseDetailView: View {
    let item: DisclosureCase

    var body: some View {
        List {
            Section("Summary") {
                Text(item.summary)
            }
            Section("Status") {
                Text(item.status.rawValue)
            }
        }
        .navigationTitle(item.title)
    }
}
#endif
