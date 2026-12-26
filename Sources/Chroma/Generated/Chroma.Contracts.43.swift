public import Chroma_Types
public import JSON

extension Chroma.Path.Tenant {
    public struct Database: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
    }
}

extension Chroma.Path.Tenant {
    public func database(_ database: String) -> Chroma.Path.Tenant.Database { .init(contract: contract, tenant: tenant, database: database) }
}

extension Chroma.Path.Tenant.Database {
    public func get() async throws(Chroma.Failure) -> Chroma.Database { try await self.contract.tenants.databases.get(tenant: self.tenant, database: self.database) }

    public func delete() async throws(Chroma.Failure) -> JSON { try await self.contract.tenants.databases.delete(tenant: self.tenant, database: self.database) }
}
