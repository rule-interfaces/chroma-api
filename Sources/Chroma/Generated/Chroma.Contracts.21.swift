public import Chroma_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ChromaContracts.API.Tenants.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CollectionsCount: CollectionsCount.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String) async throws(Chroma.Failure) -> Int32
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.CollectionsCount: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.CollectionsCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/tenants/{}/databases/by-id/{}")
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections_count"
    }
}
