public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Chroma.API.Tenants.Databases {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var get: Chroma.API.Tenants.Databases.Batch.Get { get }
        }
    }
}

extension Chroma.API.Tenants.Databases.Batch: HTTP.Interface {}
