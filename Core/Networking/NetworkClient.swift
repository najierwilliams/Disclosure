import Foundation

public protocol NetworkClient: Sendable {
    func get(from url: URL) async throws -> Data
}
