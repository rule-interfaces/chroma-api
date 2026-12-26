public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection {
    public struct Count: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection {
    public var count: Chroma.Path.Tenant.Database.Collection.Count { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection.Count {
    public func get(readLevel: ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel? = nil) async throws(Chroma.Failure) -> Int32 {
        try await self.contract.tenants.databases.collections.count.get(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery(readLevel: readLevel)
        )
    }
}
