public import Chroma_Types
public import Coder
public import IETF_RFC_9562

extension Chroma.Path.Tenant.Databases.Batch {
    public struct Get: Sendable {
        package let contract: ChromaContracts.API
        package let tenant: String
    }
}

extension Chroma.Path.Tenant.Databases.Batch {
    public var get: Chroma.Path.Tenant.Databases.Batch.Get { .init(contract: contract, tenant: tenant) }
}

extension Chroma.Path.Tenant.Databases.Batch.Get {
    public func create(ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Chroma.Failure) -> [Chroma.Database] {
        try await self.contract.tenants.databases.batch.get.create(tenant: self.tenant, ChromaContracts.API.Tenants.Databases.Batch.Get.Request.Create(ids: ids))
    }
}
