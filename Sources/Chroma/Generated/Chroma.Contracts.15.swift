public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Chroma.API.Tenants.Databases.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, database: String, collectionId: String, _ query: Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery) async throws(Chroma.Failure) -> Int64
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.Count: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Collections.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "count"
        HTTP.Query.form(Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery.self)
    }
}

extension Chroma.API.Tenants.Databases.Collections.Count {
    public enum Request {}
}

extension Chroma.API.Tenants.Databases.Collections.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var readLevel: Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel?

        public init(readLevel: Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel? = nil) {
            self.readLevel = readLevel
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery {
    public enum ReadLevel: String, Hashable, Sendable, Form.Coded {
        case indexAndWal = "index_and_wal"
        case indexOnly = "index_only"
        case indexAndBoundedWal = "index_and_bounded_wal"
    }
}
