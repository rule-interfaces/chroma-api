public import Chroma_Types

extension Chroma.Path.Tenant {
    public struct DatabasesCount: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
    }
}

extension Chroma.Path.Tenant {
    public var databasesCount: Chroma.Path.Tenant.DatabasesCount { .init(contract: contract, tenant: tenant) }
}

extension Chroma.Path.Tenant.DatabasesCount {
    public func get() async throws(Chroma.Failure) -> String { try await self.contract.tenants.databasesCount.get(tenant: self.tenant) }
}
