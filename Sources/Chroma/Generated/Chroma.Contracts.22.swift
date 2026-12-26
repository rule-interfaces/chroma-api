public import Chroma_Types
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension ChromaContracts.API.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Databases: Databases.Interface, Sendable {
        public protocol Interface {
            var batch: ChromaContracts.API.Tenants.Databases.Batch { get }
            var byId: ChromaContracts.API.Tenants.Databases.ById { get }
            var collections: ChromaContracts.API.Tenants.Databases.Collections { get }
            var collectionsCount: ChromaContracts.API.Tenants.Databases.CollectionsCount { get }
            func list(tenant: String, _ query: ChromaContracts.API.Tenants.Databases.Request.ListQuery) async throws(Chroma.Failure) -> [ChromaContracts.API.Tenants.Databases.Reply.List]
            func create(tenant: String, _ request: ChromaContracts.API.Tenants.Databases.Request.Create) async throws(Chroma.Failure) -> JSON
            func get(tenant: String, database: String) async throws(Chroma.Failure) -> Chroma.Database
            func delete(tenant: String, database: String) async throws(Chroma.Failure) -> JSON
        }
    }
}

extension ChromaContracts.API.Tenants.Databases: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        HTTP.Query.form(ChromaContracts.API.Tenants.Databases.Request.ListQuery.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Request.Create.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
    }
}

extension ChromaContracts.API.Tenants.Databases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
    }
}

extension ChromaContracts.API.Tenants.Databases {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: Int32?

        public init(limit: Int32? = nil, offset: Int32? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension ChromaContracts.API.Tenants.Databases {
    public enum Reply {}
}

extension ChromaContracts.API.Tenants.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var configurationJson: Chroma.CollectionConfiguration
        public var database: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var logPosition: Int64
        public var name: String
        public var tenant: String
        public var version: Int32
        public var dimension: Int32?
        public var metadata: [String: ChromaContracts.API.Tenants.Databases.Reply.List.Metadata]?
        public var schema: Chroma.Schema?

        public init(
            configurationJson: Chroma.CollectionConfiguration,
            database: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            logPosition: Int64,
            name: String,
            tenant: String,
            version: Int32,
            dimension: Int32? = nil,
            metadata: [String: ChromaContracts.API.Tenants.Databases.Reply.List.Metadata]? = nil,
            schema: Chroma.Schema? = nil
        ) {
            self.configurationJson = configurationJson
            self.database = database
            self.id = id
            self.logPosition = logPosition
            self.name = name
            self.tenant = tenant
            self.version = version
            self.dimension = dimension
            self.metadata = metadata
            self.schema = schema
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Reply.List.Metadata {
    public static var coder: Chroma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Chroma.has(json, ["indices", "values"]) { return .sparseVector(try Chroma.SparseVector.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .flagList(try JSON.Array(Bool.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .textList(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .sparseVector(let value): try Chroma.SparseVector.coder.json(value)
                case .flagList(let value): try JSON.Array(Bool.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ChromaContracts.API.Tenants.Databases.Reply.List {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case text(String)
        indirect case sparseVector(Chroma.SparseVector)
        indirect case flagList([Bool])
        indirect case integerList([Int64])
        indirect case numberList([Double])
        indirect case textList([String])
        case other(JSON)
    }
}
