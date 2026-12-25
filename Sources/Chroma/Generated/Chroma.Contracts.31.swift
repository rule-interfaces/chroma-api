extension Chroma.Path {
    public struct PreFlightChecks: Sendable {
        let contract: Chroma.API
        public func get() async throws(Chroma.Failure) -> Chroma.ChecklistResponse { try await self.contract.preFlightChecks.get() }
    }
}
