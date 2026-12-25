extension Chroma.Path {
    public struct Healthcheck: Sendable {
        let contract: Chroma.API
        public func get() async throws(Chroma.Failure) -> String { try await self.contract.healthcheck.get() }
    }
}
