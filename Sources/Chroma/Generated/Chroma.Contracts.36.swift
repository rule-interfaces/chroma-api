public import Chroma_Types
public import JSON

extension Chroma.Path {
    public struct Tenant: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
    }
}

extension Chroma.Path {
    public func tenant(_ tenant: String) -> Chroma.Path.Tenant { .init(contract: contract, tenant: tenant) }
}

extension Chroma.Path.Tenant {
    public func get() async throws(Chroma.Failure) -> Chroma.GetTenantResponse { try await self.contract.tenants.get(tenant: self.tenant) }

    public func update(resourceName: String) async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.update(tenant: self.tenant, ChromaContracts.API.Tenants.Request.Update(resourceName: resourceName))
    }
}
