public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection {
    public struct IndexingStatus: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection {
    public var indexingStatus: Chroma.Path.Tenant.Database.Collection.IndexingStatus { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection.IndexingStatus {
    public func get() async throws(Chroma.Failure) -> Chroma.IndexStatusResponse {
        try await self.contract.tenants.databases.collections.indexingStatus.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
    }
}
