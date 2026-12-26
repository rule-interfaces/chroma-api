public import Chroma_Types
public import JSON

extension Chroma.Path.Tenant.Database.Collection.Functions {
    public struct Attach: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection.Functions {
    public var attach: Chroma.Path.Tenant.Database.Collection.Functions.Attach { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}

extension Chroma.Path.Tenant.Database.Collection.Functions.Attach {
    public func create(functionId: String, name: String, outputCollection: String, params: JSON? = nil) async throws(Chroma.Failure) -> Chroma.AttachFunctionResponse {
        try await self.contract.tenants.databases.collections.functions.attach.create(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            ChromaContracts.API.Tenants.Databases.Collections.Functions.Attach.Request.Create(functionId: functionId, name: name, outputCollection: outputCollection, params: params)
        )
    }
}
