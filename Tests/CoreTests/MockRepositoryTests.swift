import XCTest
@testable import DisclosureCore

final class MockRepositoryTests: XCTestCase {
    func testMockCaseRepositoryReturnsCases() async {
        let repository = MockCaseRepository()
        let cases = await repository.allCases()

        XCTAssertFalse(cases.isEmpty)
        XCTAssertEqual(cases.first?.title, "Mock Case: Coastal Lights")
    }

    func testMockReportRepositorySubmitAddsReport() async {
        let repository = MockReportRepository()
        let initial = await repository.recentReports().count

        let report = Report(
            observedAt: Date(),
            location: ReportLocation(displayName: "Test Location", precision: .approximate),
            description: "Test report",
            trust: TrustMetadata(classification: .userClaim, verificationStatus: .unverified)
        )

        await repository.submit(report: report)
        let updated = await repository.recentReports().count

        XCTAssertEqual(updated, initial + 1)
    }

    func testMockDataContainsAIGeneratedAnalysisLabel() {
        let analyses = MockData.cases.flatMap(\.analyses)

        XCTAssertTrue(analyses.contains(where: { $0.isAI }))
    }
}
