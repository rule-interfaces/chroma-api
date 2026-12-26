public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection {
    public struct ForkCount: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection {
    public var forkCount: Chroma.Path.Tenant.Database.Collection.ForkCount { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection.ForkCount {
    public func get() async throws(Chroma.Failure) -> Chroma.ForkCountResponse {
        try await self.contract.tenants.databases.collections.forkCount.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
    }
}
