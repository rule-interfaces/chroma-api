public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Chroma.API.Tenants.Databases.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ById: ById.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String, collectionId: String) async throws(Chroma.Failure) -> Chroma.Collection
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.ById: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Collections.ById.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections/by-id"
        \.collectionId
    }
}
