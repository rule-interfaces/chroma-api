public import Chroma_Types
public import JSON

extension Chroma.Path.Tenant {
    public struct Databases: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
    }
}

extension Chroma.Path.Tenant {
    public var databases: Chroma.Path.Tenant.Databases { .init(contract: contract, tenant: tenant) }
}

extension Chroma.Path.Tenant.Databases {
    public func list(limit: Int32? = nil, offset: Int32? = nil) async throws(Chroma.Failure) -> [ChromaContracts.API.Tenants.Databases.Reply.List] {
        try await self.contract.tenants.databases.list(tenant: self.tenant, ChromaContracts.API.Tenants.Databases.Request.ListQuery(limit: limit, offset: offset))
    }

    public func create(name: String) async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.databases.create(tenant: self.tenant, ChromaContracts.API.Tenants.Databases.Request.Create(name: name))
    }
}
