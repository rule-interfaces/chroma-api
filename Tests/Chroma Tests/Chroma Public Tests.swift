import Byte
import Chroma
import Chroma_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `Chroma Public Tests` {
    @Test(.hang)
    func `names a call type and calls it`() async throws {
        let chroma = Chroma.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "1.0.0".utf8.map(Byte.init(bitPattern:)))
        })
        let call: Chroma.API.Call = .version(.get(.init()))

        #expect(try Chroma.API.Laws.reads(call))
        try await chroma(call)
        #expect(try await chroma.version.get() == "1.0.0")
    }
}
