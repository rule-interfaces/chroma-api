extension Chroma.Path {
    public struct Auth: Sendable {
        let contract: Chroma.API
        public var identity: Chroma.Path.Auth.Identity { .init(contract: contract) }

        public struct Identity: Sendable {
            let contract: Chroma.API
            public func get() async throws(Chroma.Failure) -> Chroma.GetUserIdentityResponse { try await self.contract.auth.identity.get() }
        }
    }
}
