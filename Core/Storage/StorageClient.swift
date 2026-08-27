import Foundation

public protocol StorageClient: Sendable {
    func store(data: Data, path: String) async throws
    func load(path: String) async throws -> Data
}
