public import Chroma_Types
public import Coder
public import IETF_RFC_9562

extension Chroma.Path.Tenant.Databases {
    public struct Database: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
        package let databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Chroma.Path.Tenant.Databases {
    public func database(_ databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Chroma.Path.Tenant.Databases.Database { .init(contract: contract, tenant: tenant, databaseId: databaseId) }
}

extension Chroma.Path.Tenant.Databases.Database {
    public func get() async throws(Chroma.Failure) -> Chroma.Database { try await self.contract.tenants.databases.byId.get(tenant: self.tenant, databaseId: self.databaseId) }
}
