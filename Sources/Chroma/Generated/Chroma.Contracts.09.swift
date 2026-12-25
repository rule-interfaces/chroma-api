public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Chroma.API.Tenants.Databases {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ById: ById.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, databaseId: String) async throws(Chroma.Failure) -> Chroma.Database
        }
    }
}

extension Chroma.API.Tenants.Databases.ById: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.ById.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases/by-id"
        \.databaseId
    }
}
