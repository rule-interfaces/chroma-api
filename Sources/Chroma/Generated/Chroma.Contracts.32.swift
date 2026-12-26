public import Chroma_Types

extension Chroma.Path {
    public struct PreFlightChecks: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var preFlightChecks: Chroma.Path.PreFlightChecks { .init(contract: contract) }
}

extension Chroma.Path.PreFlightChecks {
    public func get() async throws(Chroma.Failure) -> Chroma.ChecklistResponse { try await self.contract.preFlightChecks.get() }
}
