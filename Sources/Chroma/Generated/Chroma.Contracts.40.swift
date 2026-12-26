public import Chroma_Types

extension Chroma.Path.Tenant.Databases {
    public struct ById: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
    }
}

extension Chroma.Path.Tenant.Databases {
    public var byId: Chroma.Path.Tenant.Databases.ById { .init(contract: contract, tenant: tenant) }
}
