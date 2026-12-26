public import Chroma_Types
public import JSON

extension Chroma.Path.Tenant.Database.Collection.Conditional {
    public struct Get: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection.Conditional {
    public var get: Chroma.Path.Tenant.Database.Collection.Conditional.Get { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection.Conditional.Get {
    public func create(
        where: JSON? = nil,
        whereDocument: JSON? = nil,
        ids: [String]? = nil,
        include: [ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create.Include]? = nil,
        limit: Int32? = nil,
        offset: Int32? = nil,
        readToken: Int64? = nil
    ) async throws(Chroma.Failure) -> Chroma.ConditionalGetResponse {
        try await self.contract.tenants.databases.collections.conditional.get.create(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create(
                where: `where`,
                whereDocument: whereDocument,
                ids: ids,
                include: include,
                limit: limit,
                offset: offset,
                readToken: readToken
            )
        )
    }
}
