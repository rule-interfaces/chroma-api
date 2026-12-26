public import Chroma_Types

extension Chroma.Path {
    public struct Heartbeat: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var heartbeat: Chroma.Path.Heartbeat { .init(contract: contract) }
}

extension Chroma.Path.Heartbeat {
    public func get() async throws(Chroma.Failure) -> Chroma.HeartbeatResponse { try await self.contract.heartbeat.get() }
}
