import Foundation

public class SeesturmModelModule {

    public static func createSeesturmModelType(id: UUID, delay: Double? = nil) async throws -> SeesturmModelType {
        if let delay = delay {
            try await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
        }
        return SeesturmModelType(id: id)
    }

    /// An example of a type that can be bridged between Swift and Kotlin
    public struct SeesturmModelType: Identifiable, Hashable, Codable {
        public var id: UUID
    }
}
