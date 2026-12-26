public import Chroma_Types

extension Chroma.Path.Auth {
    public struct Identity: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path.Auth {
    public var identity: Chroma.Path.Auth.Identity { .init(contract: contract) }
}

extension Chroma.Path.Auth.Identity {
    public func get() async throws(Chroma.Failure) -> Chroma.GetUserIdentityResponse { try await self.contract.auth.identity.get() }
}
