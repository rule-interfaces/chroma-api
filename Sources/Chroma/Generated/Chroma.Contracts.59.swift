public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection {
    public struct Function: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
        package let functionName: String
    }
}

extension Chroma.Path.Tenant.Database.Collection {
    public func function(_ functionName: String) -> Chroma.Path.Tenant.Database.Collection.Function {
        .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId, functionName: functionName)
    }
}

extension Chroma.Path.Tenant.Database.Collection.Function {
    public func get() async throws(Chroma.Failure) -> Chroma.GetAttachedFunctionResponse {
        try await self.contract.tenants.databases.collections.functions.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId, functionName: self.functionName)
    }
}
