public import Chroma_Types

extension Chroma.Path.Tenant.Databases {
    public struct Batch: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
    }
}

extension Chroma.Path.Tenant.Databases {
    public var batch: Chroma.Path.Tenant.Databases.Batch { .init(contract: contract, tenant: tenant) }
}
