extension Chroma.Path {
    public struct Version: Sendable {
        let contract: Chroma.API
        public func get() async throws(Chroma.Failure) -> String { try await self.contract.version.get() }
    }
}
