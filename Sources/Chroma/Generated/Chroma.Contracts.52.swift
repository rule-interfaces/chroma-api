public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection.Conditional {
    public struct Commit: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection.Conditional {
    public var commit: Chroma.Path.Tenant.Database.Collection.Conditional.Commit { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection.Conditional.Commit {
    public func create(operations: [Chroma.ConditionalTransactionOperationPayload], readIds: [String]? = nil, readToken: Int64? = nil) async throws(Chroma.Failure) -> Chroma.ConditionalCommitResult {
        try await self.contract.tenants.databases.collections.conditional.commit.create(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Request.Create(operations: operations, readIds: readIds, readToken: readToken)
        )
    }
}
