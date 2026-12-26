public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collection {
    public struct Conditional: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
        package let collectionId: String
    }
}

extension Chroma.Path.Tenant.Database.Collection {
    public var conditional: Chroma.Path.Tenant.Database.Collection.Conditional { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
}
