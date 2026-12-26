public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChromaContracts.API.Tenants.Databases.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conditional: Conditional.Interface, Sendable {
        public protocol Interface {
            var commit: ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit { get }
            var get: ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get { get }
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional: HTTP.Interface {}
