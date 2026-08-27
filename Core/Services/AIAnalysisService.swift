import Foundation

public struct AIAnalysisResult: Codable, Equatable, Sendable {
    public var summary: String
    public var confidence: Double
    public var generatedAt: Date
    public var classification: ContentClassification

    public init(
        summary: String,
        confidence: Double,
        generatedAt: Date = Date(),
        classification: ContentClassification = .aiGeneratedAnalysis
    ) {
        self.summary = summary
        self.confidence = confidence
        self.generatedAt = generatedAt
        self.classification = classification
    }
}

public protocol AIAnalysisService: Sendable {
    func analyze(evidence: Evidence) async -> AIAnalysisResult
}

public struct MockAIAnalysisService: AIAnalysisService {
    public init() {}

    public func analyze(evidence: Evidence) async -> AIAnalysisResult {
        AIAnalysisResult(
            summary: "AI-generated analysis for demo only. Findings are not verified facts.",
            confidence: 0.42
        )
    }
}
