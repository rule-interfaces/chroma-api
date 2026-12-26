public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection {
    public struct AttachedFunctions: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection {
    public var attachedFunctions: Chroma.Path.Tenant.Database.Collection.AttachedFunctions { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}
