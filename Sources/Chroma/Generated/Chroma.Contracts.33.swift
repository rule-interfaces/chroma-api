public import Chroma_Types

extension Chroma.Path {
    public struct Reset: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var reset: Chroma.Path.Reset { .init(contract: contract) }
}

extension Chroma.Path.Reset {
    public func create() async throws(Chroma.Failure) -> String { try await self.contract.reset.create() }
}
