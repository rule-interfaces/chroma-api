public import Chroma_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ChromaContracts.API.Tenants.Databases.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndexingStatus: IndexingStatus.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String, collectionId: String) async throws(Chroma.Failure) -> Chroma.IndexStatusResponse
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.IndexingStatus: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Collections.IndexingStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/tenants/{}/databases/{}/collections/by-id/{}")
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "indexing_status"
    }
}
