public import Chroma_Types

extension Chroma.Path.Tenant.Database.Collections {
    public struct ById: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let database: String
    }
}

extension Chroma.Path.Tenant.Database.Collections {
    public var byId: Chroma.Path.Tenant.Database.Collections.ById { .init(contract: contract, tenant: tenant, database: database) }
}
