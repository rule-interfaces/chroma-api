public import Chroma_Types

extension Chroma.Path.Tenant.Database {
    public struct CollectionsCount: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
    }
}

extension Chroma.Path.Tenant.Database {
    public var collectionsCount: Chroma.Path.Tenant.Database.CollectionsCount { .init(contract: contract, tenant: tenant, database: database) }
}

extension Chroma.Path.Tenant.Database.CollectionsCount {
    public func get() async throws(Chroma.Failure) -> Int32 { try await self.contract.tenants.databases.collectionsCount.get(tenant: self.tenant, database: self.database) }
}
