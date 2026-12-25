public import JSON

extension Chroma.Path {
    public struct Tenants: Sendable {
        let contract: Chroma.API
        public func create(name: String) async throws(Chroma.Failure) -> JSON { try await self.contract.tenants.create(Chroma.API.Tenants.Request.Create(name: name)) }
    }
}
