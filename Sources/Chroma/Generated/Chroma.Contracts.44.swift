public import Chroma_Types

extension Chroma.Path.Tenant.Database {
    public struct Collections: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
    }
}

extension Chroma.Path.Tenant.Database {
    public var collections: Chroma.Path.Tenant.Database.Collections { .init(contract: contract, tenant: tenant, database: database) }
}

extension Chroma.Path.Tenant.Database.Collections {
    public func list(limit: Int32? = nil, offset: Int32? = nil) async throws(Chroma.Failure) -> [ChromaContracts.API.Tenants.Databases.Collections.Reply.List] {
        try await self.contract.tenants.databases.collections.list(
            tenant: self.tenant,
            database: self.database,
            ChromaContracts.API.Tenants.Databases.Collections.Request.ListQuery(limit: limit, offset: offset)
        )
    }

    public func create(
        name: String,
        configuration: Chroma.CollectionConfiguration? = nil,
        getOrCreate: Bool? = nil,
        metadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Request.Create.Metadata]? = nil,
        schema: Chroma.Schema? = nil
    ) async throws(Chroma.Failure) -> Chroma.Collection {
        try await self.contract.tenants.databases.collections.create(
            tenant: self.tenant,
            database: self.database,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Create(name: name, configuration: configuration, getOrCreate: getOrCreate, metadata: metadata, schema: schema)
        )
    }
}
