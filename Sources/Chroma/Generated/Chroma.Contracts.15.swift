public import Chroma_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ChromaContracts.API.Tenants.Databases.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String, collectionId: String, _ query: ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery) async throws(Chroma.Failure) -> Int32
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Count: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Collections.Count.Get: HTTP.Operation {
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
        "count"
        HTTP.Query.form(ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Count {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Collections.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var readLevel: ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel?

        public init(readLevel: ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel? = nil) {
            self.readLevel = readLevel
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel {
    public var description: String { rawValue }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Count.Request.GetQuery {
    public enum ReadLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case indexAndWal = "index_and_wal"
        case indexOnly = "index_only"
        case indexAndBoundedWal = "index_and_bounded_wal"
    }
}
