public import Chroma_Types

extension Chroma.Path {
    public struct Version: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var version: Chroma.Path.Version { .init(contract: contract) }
}

extension Chroma.Path.Version {
    public func get() async throws(Chroma.Failure) -> String { try await self.contract.version.get() }
}
