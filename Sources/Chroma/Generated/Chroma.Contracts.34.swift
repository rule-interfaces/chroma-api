public import Chroma_Types
public import JSON

extension Chroma.Path {
    public struct Tenants: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var tenants: Chroma.Path.Tenants { .init(contract: contract) }
}

extension Chroma.Path.Tenants {
    public func create(name: String) async throws(Chroma.Failure) -> JSON { try await self.contract.tenants.create(ChromaContracts.API.Tenants.Request.Create(name: name)) }
}
