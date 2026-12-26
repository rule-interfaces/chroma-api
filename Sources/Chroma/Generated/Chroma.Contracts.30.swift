public import Chroma_Types

extension Chroma.Path {
    public struct Healthcheck: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var healthcheck: Chroma.Path.Healthcheck { .init(contract: contract) }
}

extension Chroma.Path.Healthcheck {
    public func get() async throws(Chroma.Failure) -> String { try await self.contract.healthcheck.get() }
}
