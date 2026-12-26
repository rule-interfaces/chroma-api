public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collections {
    public struct Collection: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collections {
    public func collection(_ collectionId: String) -> Chroma.Path.Tenant.Database.Collections.Collection { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collections.Collection {
    public func get() async throws(Chroma.Failure) -> Chroma.Collection {
        try await self.contract.tenants.databases.collections.byId.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
    }
}
