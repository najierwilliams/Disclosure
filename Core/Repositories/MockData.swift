import Foundation

public enum MockData {
    private static func parse(_ value: String) -> Date {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter.date(from: value) ?? Date()
    }

    public static let evidence: [Evidence] = {
        let source = Provenance(
            sourceName: "Mock witness upload",
            originalURL: URL(string: "https://example.com/mock-evidence"),
            uploadedAt: parse("2026-08-01T21:15:00Z"),
            submittedByUserID: UUID(),
            evidenceHash: "mock-hash-001"
        )

        let trust = TrustMetadata(
            classification: .userClaim,
            verificationStatus: .underReview,
            analystNotes: "Demo content for app bootstrap.",
            aiAnalysisSummary: "AI-generated analysis is sample data only.",
            confidenceLevel: 0.35
        )

        return [
            Evidence(
                id: UUID(uuidString: "00000000-0000-0000-0000-000000000101") ?? UUID(),
                title: "Mock Night Sky Photo",
                type: .photo,
                summary: "Demo image showing lights near horizon.",
                provenance: source,
                trust: trust
            ),
            Evidence(
                id: UUID(uuidString: "00000000-0000-0000-0000-000000000102") ?? UUID(),
                title: "Mock Audio Witness Note",
                type: .audio,
                summary: "Demo audio transcription from witness statement.",
                provenance: source,
                trust: trust
            )
        ]
    }()

    public static let reports: [Report] = {
        let trust = TrustMetadata(
            classification: .userClaim,
            verificationStatus: .unverified,
            analystNotes: "User-submitted claim pending review.",
            confidenceLevel: 0.2
        )

        return [
            Report(
                id: UUID(uuidString: "00000000-0000-0000-0000-000000000201") ?? UUID(),
                observedAt: parse("2026-07-29T20:40:00Z"),
                reportedAt: parse("2026-07-29T21:10:00Z"),
                location: ReportLocation(displayName: "Mock Region (Approximate)", precision: .approximate),
                description: "Demo report: two lights moved steadily before fading.",
                duration: "~3 minutes",
                direction: "Northwest",
                estimatedAltitude: "Unknown",
                numberOfWitnesses: 2,
                weatherConditions: "Clear skies",
                nearbyAircraft: "Not observed",
                evidenceIDs: evidence.map(\.id),
                additionalFields: [ReportField(key: "objectShape", value: "indeterminate")],
                allowPublicPublishing: false,
                anonymousSubmission: true,
                trust: trust
            )
        ]
    }()

    public static let cases: [DisclosureCase] = {
        let trust = TrustMetadata(
            classification: .expertAnalysis,
            verificationStatus: .underReview,
            analystNotes: "Case remains unresolved pending corroboration.",
            aiAnalysisSummary: "AI-generated analysis suggests possible conventional aerial sources.",
            confidenceLevel: 0.5
        )

        let timeline = [
            TimelineEvent(
                occurredAt: parse("2026-07-29T20:40:00Z"),
                title: "Initial sighting",
                details: "Witnesses reported moving lights over the horizon.",
                classification: .userClaim
            ),
            TimelineEvent(
                occurredAt: parse("2026-07-30T10:15:00Z"),
                title: "Analyst triage",
                details: "Initial review completed; no definitive explanation.",
                classification: .expertAnalysis
            )
        ]

        return [
            DisclosureCase(
                id: UUID(uuidString: "00000000-0000-0000-0000-000000000301") ?? UUID(),
                title: "Mock Case: Coastal Lights",
                summary: "Demo case for bootstrap. Unresolved indicates insufficient evidence, not extraterrestrial origin.",
                status: .underReview,
                reportIDs: reports.map(\.id),
                evidenceIDs: evidence.map(\.id),
                sourceLinks: [URL(string: "https://example.com/mock-case-source")!],
                timeline: timeline,
                analyses: [
                    CaseAnalysis(
                        author: "Disclosure Analyst",
                        isAI: false,
                        summary: "Current data is inconclusive. Additional corroboration needed."
                    ),
                    CaseAnalysis(
                        author: "Disclosure AI",
                        isAI: true,
                        summary: "AI-generated analysis: detected light patterns could align with known aircraft behavior."
                    )
                ],
                trust: trust
            )
        ]
    }()

    public static let elevateActivities: [ElevateActivity] = [
        ElevateActivity(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000401") ?? UUID(),
            title: "Grounding Breath",
            category: .breathwork,
            durationMinutes: 5,
            prompt: "Take five calm breaths and note one observation in your environment."
        ),
        ElevateActivity(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000402") ?? UUID(),
            title: "Reflection Prompt",
            category: .journaling,
            durationMinutes: 10,
            prompt: "Write about a moment of curiosity and what you learned from it."
        )
    ]

    public static let user = UserProfile(
        id: UUID(uuidString: "00000000-0000-0000-0000-000000000501") ?? UUID(),
        displayName: "Demo Investigator",
        bio: "Mock profile for bootstrap and UI preview.",
        savedCaseIDs: cases.map(\.id),
        savedEvidenceIDs: evidence.map(\.id),
        submittedReportIDs: reports.map(\.id),
        elevateActivityIDs: elevateActivities.map(\.id),
        reputationScore: 12,
        isProfilePublic: false
    )
}
