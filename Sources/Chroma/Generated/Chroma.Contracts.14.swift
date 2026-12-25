public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Chroma.API.Tenants.Databases.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conditional: Conditional.Interface, Sendable {
        public protocol Interface {
            var commit: Chroma.API.Tenants.Databases.Collections.Conditional.Commit { get }
            var get: Chroma.API.Tenants.Databases.Collections.Conditional.Get { get }
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.Conditional: HTTP.Interface {}
