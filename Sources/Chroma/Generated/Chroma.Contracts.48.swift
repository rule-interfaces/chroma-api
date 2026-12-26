public import Chroma_Types
public import JSON

extension Chroma.Path.Tenant.Database {
    public struct Collection: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database {
    public func collection(_ collectionId: String) -> Chroma.Path.Tenant.Database.Collection { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection {
    public func get() async throws(Chroma.Failure) -> Chroma.Collection {
        try await self.contract.tenants.databases.collections.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
    }

    public func replace(
        newConfiguration: Chroma.UpdateCollectionConfiguration? = nil,
        newMetadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Request.Replace.NewMetadata]? = nil,
        newName: String? = nil
    ) async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.databases.collections.replace(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Replace(newConfiguration: newConfiguration, newMetadata: newMetadata, newName: newName)
        )
    }

    public func delete() async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.databases.collections.delete(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
    }

    public func add(
        embeddings: Chroma.EmbeddingsPayload,
        ids: [String],
        documents: [String?]? = nil,
        metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Add.Metadatas]?]? = nil,
        uris: [String?]? = nil
    ) async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.databases.collections.add(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Add(embeddings: embeddings, ids: ids, documents: documents, metadatas: metadatas, uris: uris)
        )
    }

    public func delete(where: JSON? = nil, whereDocument: JSON? = nil, ids: [String]? = nil, limit: Int32? = nil) async throws(Chroma.Failure) -> Chroma.DeleteCollectionRecordsResponse {
        try await self.contract.tenants.databases.collections.delete(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.DeleteTenantDatabaseCollectionIdRequest(where: `where`, whereDocument: whereDocument, ids: ids, limit: limit)
        )
    }

    public func fork(newName: String) async throws(Chroma.Failure) -> Chroma.Collection {
        try await self.contract.tenants.databases.collections.fork(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Fork(newName: newName)
        )
    }

    public func get(
        where: JSON? = nil,
        whereDocument: JSON? = nil,
        ids: [String]? = nil,
        include: [ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest.Include]? = nil,
        limit: Int32? = nil,
        offset: Int32? = nil
    ) async throws(Chroma.Failure) -> Chroma.GetResponse {
        try await self.contract.tenants.databases.collections.get(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest(
                where: `where`,
                whereDocument: whereDocument,
                ids: ids,
                include: include,
                limit: limit,
                offset: offset
            )
        )
    }

    public func query(
        _ query: ChromaContracts.API.Tenants.Databases.Collections.Request.Query2,
        _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Query
    ) async throws(Chroma.Failure) -> Chroma.QueryResponse {
        try await self.contract.tenants.databases.collections.query(tenant: self.tenant, database: self.database, collectionId: self.collectionId, query, request)
    }

    public func search(
        searches: [Chroma.SearchPayload],
        readLevel: ChromaContracts.API.Tenants.Databases.Collections.Request.Search.ReadLevel? = nil
    ) async throws(Chroma.Failure) -> Chroma.SearchResponse {
        try await self.contract.tenants.databases.collections.search(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Search(searches: searches, readLevel: readLevel)
        )
    }

    public func update(
        ids: [String],
        documents: [String?]? = nil,
        embeddings: Chroma.UpdateEmbeddingsPayload? = nil,
        metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Update.Metadatas]?]? = nil,
        uris: [String?]? = nil
    ) async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.databases.collections.update(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Update(ids: ids, documents: documents, embeddings: embeddings, metadatas: metadatas, uris: uris)
        )
    }

    public func upsert(
        embeddings: Chroma.EmbeddingsPayload,
        ids: [String],
        documents: [String?]? = nil,
        metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert.Metadatas]?]? = nil,
        uris: [String?]? = nil
    ) async throws(Chroma.Failure) -> JSON {
        try await self.contract.tenants.databases.collections.upsert(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert(embeddings: embeddings, ids: ids, documents: documents, metadatas: metadatas, uris: uris)
        )
    }
}
