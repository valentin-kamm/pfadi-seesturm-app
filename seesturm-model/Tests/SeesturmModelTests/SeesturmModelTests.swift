import Testing
import Foundation
@testable import SeesturmModel

@Suite struct SeesturmModelTests {

    @Test func seesturmModel() throws {
        #expect(1 + 2 == 3, "basic test")
    }

    @Test func asyncThrowsFunction() async throws {
        let id = UUID()
        let type: SeesturmModelModule.SeesturmModelType = try await SeesturmModelModule.createSeesturmModelType(id: id, delay: 0.001)
        #expect(type.id == id)
    }

}
