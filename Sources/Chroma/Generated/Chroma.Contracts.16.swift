public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Chroma.API.Tenants.Databases.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForkCount: ForkCount.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String, collectionId: String) async throws(Chroma.Failure) -> Chroma.ForkCountResponse
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.ForkCount: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Collections.ForkCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "fork_count"
    }
}
