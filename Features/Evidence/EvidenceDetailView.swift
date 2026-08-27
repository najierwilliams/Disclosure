#if canImport(SwiftUI)
import SwiftUI
import DisclosureCore

struct EvidenceDetailView: View {
    let item: Evidence

    var body: some View {
        List {
            Text(item.summary)
            Text("Type: \(item.type.rawValue)")
            Text("Source: \(item.provenance.sourceName)")
        }
        .navigationTitle(item.title)
    }
}
#endif
