public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Chroma.API.Tenants.Databases {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CollectionsCount: CollectionsCount.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String) async throws(Chroma.Failure) -> Int64
        }
    }
}

extension Chroma.API.Tenants.Databases.CollectionsCount: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.CollectionsCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections_count"
    }
}
