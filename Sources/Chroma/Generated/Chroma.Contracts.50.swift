public import Chroma_Types
public import Coder
public import IETF_RFC_9562

extension Chroma.Path.Tenant.Database.Collection.AttachedFunctions {
    public struct Item: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
        package let name: String
    }
}

extension Chroma.Path.Tenant.Database.Collection.AttachedFunctions {
    public func callAsFunction(_ name: String) -> Chroma.Path.Tenant.Database.Collection.AttachedFunctions.Item {
        .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId, name: name)
    }
}

extension Chroma.Path.Tenant.Database.Collection.AttachedFunctions.Item {
    public func addInput(inputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Chroma.Failure) -> Chroma.AddAttachedFunctionInputResponse {
        try await self.contract.tenants.databases.collections.attachedFunctions.addInput(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            name: self.name,
            ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request.AddInput(inputCollectionId: inputCollectionId)
        )
    }

    public func detach(deleteOutput: Bool? = nil) async throws(Chroma.Failure) -> Chroma.DetachFunctionResponse {
        try await self.contract.tenants.databases.collections.attachedFunctions.detach(
            tenant: self.tenant,
            database: self.database,
            collectionId: self.collectionId,
            name: self.name,
            ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request.Detach(deleteOutput: deleteOutput)
        )
    }
}
