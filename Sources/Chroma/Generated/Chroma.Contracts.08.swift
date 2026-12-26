public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChromaContracts.API.Tenants.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var get: ChromaContracts.API.Tenants.Databases.Batch.Get { get }
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Batch: HTTP.Interface {}
