extension Chroma.Path {
    public struct Heartbeat: Sendable {
        let contract: Chroma.API
        public func get() async throws(Chroma.Failure) -> Chroma.HeartbeatResponse { try await self.contract.heartbeat.get() }
    }
}
