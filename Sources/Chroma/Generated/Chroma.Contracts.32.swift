extension Chroma.Path {
    public struct Reset: Sendable {
        let contract: Chroma.API
        public func create() async throws(Chroma.Failure) -> String { try await self.contract.reset.create() }
    }
}
