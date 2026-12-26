public import Chroma_Types
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension ChromaContracts.API.Tenants.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var byId: ChromaContracts.API.Tenants.Databases.Collections.ById { get }
            var attachedFunctions: ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions { get }
            var conditional: ChromaContracts.API.Tenants.Databases.Collections.Conditional { get }
            var count: ChromaContracts.API.Tenants.Databases.Collections.Count { get }
            var forkCount: ChromaContracts.API.Tenants.Databases.Collections.ForkCount { get }
            var functions: ChromaContracts.API.Tenants.Databases.Collections.Functions { get }
            var indexingStatus: ChromaContracts.API.Tenants.Databases.Collections.IndexingStatus { get }
            func list(
                tenant: String,
                database: String,
                _ query: ChromaContracts.API.Tenants.Databases.Collections.Request.ListQuery
            ) async throws(Chroma.Failure) -> [ChromaContracts.API.Tenants.Databases.Collections.Reply.List]
            func create(tenant: String, database: String, _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Create) async throws(Chroma.Failure) -> Chroma.Collection
            func get(tenant: String, database: String, collectionId: String) async throws(Chroma.Failure) -> Chroma.Collection
            func replace(tenant: String, database: String, collectionId: String, _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Replace) async throws(Chroma.Failure) -> JSON
            func delete(tenant: String, database: String, collectionId: String) async throws(Chroma.Failure) -> JSON
            func add(tenant: String, database: String, collectionId: String, _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Add) async throws(Chroma.Failure) -> JSON
            func delete(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.DeleteTenantDatabaseCollectionIdRequest
            ) async throws(Chroma.Failure) -> Chroma.DeleteCollectionRecordsResponse
            func fork(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Fork
            ) async throws(Chroma.Failure) -> Chroma.Collection
            func get(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest
            ) async throws(Chroma.Failure) -> Chroma.GetResponse
            func query(
                tenant: String,
                database: String,
                collectionId: String,
                _ query: ChromaContracts.API.Tenants.Databases.Collections.Request.Query2,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Query
            ) async throws(Chroma.Failure) -> Chroma.QueryResponse
            func search(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Search
            ) async throws(Chroma.Failure) -> Chroma.SearchResponse
            func update(tenant: String, database: String, collectionId: String, _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Update) async throws(Chroma.Failure) -> JSON
            func upsert(tenant: String, database: String, collectionId: String, _ request: ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert) async throws(Chroma.Failure) -> JSON
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/tenants/{}/databases/by-id/{}")
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        HTTP.Query.form(ChromaContracts.API.Tenants.Databases.Collections.Request.ListQuery.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Create.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.GetTenantDatabaseCollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Replace.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.DeleteTenantDatabaseCollectionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "add"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Add.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.DeleteTenantDatabaseCollectionIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "delete"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.DeleteTenantDatabaseCollectionIdRequest.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "fork"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Fork.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.GetTenantDatabaseCollectionIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "get"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "query"
        HTTP.Query.form(ChromaContracts.API.Tenants.Databases.Collections.Request.Query2.self)
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Query.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "search"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Search.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "update"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Update.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "upsert"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var configuration: Chroma.CollectionConfiguration?
        public var getOrCreate: Bool?
        public var metadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Request.Create.Metadata]?
        public var schema: Chroma.Schema?

        public init(
            name: String,
            configuration: Chroma.CollectionConfiguration? = nil,
            getOrCreate: Bool? = nil,
            metadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Request.Create.Metadata]? = nil,
            schema: Chroma.Schema? = nil
        ) {
            self.name = name
            self.configuration = configuration
            self.getOrCreate = getOrCreate
            self.metadata = metadata
            self.schema = schema
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var newConfiguration: Chroma.UpdateCollectionConfiguration?
        public var newMetadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Request.Replace.NewMetadata]?
        public var newName: String?

        public init(
            newConfiguration: Chroma.UpdateCollectionConfiguration? = nil,
            newMetadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Request.Replace.NewMetadata]? = nil,
            newName: String? = nil
        ) {
            self.newConfiguration = newConfiguration
            self.newMetadata = newMetadata
            self.newName = newName
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var embeddings: Chroma.EmbeddingsPayload
        public var ids: [String]
        public var documents: [String?]?
        public var metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Add.Metadatas]?]?
        public var uris: [String?]?

        public init(
            embeddings: Chroma.EmbeddingsPayload,
            ids: [String],
            documents: [String?]? = nil,
            metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Add.Metadatas]?]? = nil,
            uris: [String?]? = nil
        ) {
            self.embeddings = embeddings
            self.ids = ids
            self.documents = documents
            self.metadatas = metadatas
            self.uris = uris
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTenantDatabaseCollectionIdRequest: Hashable, Sendable, JSON.Coded {
        public var `where`: JSON?
        public var whereDocument: JSON?
        public var ids: [String]?
        public var limit: Int32?

        public init(where: JSON? = nil, whereDocument: JSON? = nil, ids: [String]? = nil, limit: Int32? = nil) {
            self.`where` = `where`
            self.whereDocument = whereDocument
            self.ids = ids
            self.limit = limit
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var newName: String

        public init(newName: String) {
            self.newName = newName
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTenantDatabaseCollectionIdRequest: Hashable, Sendable, JSON.Coded {
        public var `where`: JSON?
        public var whereDocument: JSON?
        public var ids: [String]?
        public var include: [ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest.Include]?
        public var limit: Int32?
        public var offset: Int32?

        public init(
            where: JSON? = nil,
            whereDocument: JSON? = nil,
            ids: [String]? = nil,
            include: [ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest.Include]? = nil,
            limit: Int32? = nil,
            offset: Int32? = nil
        ) {
            self.`where` = `where`
            self.whereDocument = whereDocument
            self.ids = ids
            self.include = include
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: Int32?

        public init(limit: Int32? = nil, offset: Int32? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var queryEmbeddings: [[Double]]
        public var `where`: JSON?
        public var whereDocument: JSON?
        public var ids: [String]?
        public var include: [ChromaContracts.API.Tenants.Databases.Collections.Request.Query.Include]?
        public var nResults: Int32?

        public init(
            queryEmbeddings: [[Double]],
            where: JSON? = nil,
            whereDocument: JSON? = nil,
            ids: [String]? = nil,
            include: [ChromaContracts.API.Tenants.Databases.Collections.Request.Query.Include]? = nil,
            nResults: Int32? = nil
        ) {
            self.queryEmbeddings = queryEmbeddings
            self.`where` = `where`
            self.whereDocument = whereDocument
            self.ids = ids
            self.include = include
            self.nResults = nResults
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var searches: [Chroma.SearchPayload]
        public var readLevel: ChromaContracts.API.Tenants.Databases.Collections.Request.Search.ReadLevel?

        public init(searches: [Chroma.SearchPayload], readLevel: ChromaContracts.API.Tenants.Databases.Collections.Request.Search.ReadLevel? = nil) {
            self.searches = searches
            self.readLevel = readLevel
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var documents: [String?]?
        public var embeddings: Chroma.UpdateEmbeddingsPayload?
        public var metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Update.Metadatas]?]?
        public var uris: [String?]?

        public init(
            ids: [String],
            documents: [String?]? = nil,
            embeddings: Chroma.UpdateEmbeddingsPayload? = nil,
            metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Update.Metadatas]?]? = nil,
            uris: [String?]? = nil
        ) {
            self.ids = ids
            self.documents = documents
            self.embeddings = embeddings
            self.metadatas = metadatas
            self.uris = uris
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var embeddings: Chroma.EmbeddingsPayload
        public var ids: [String]
        public var documents: [String?]?
        public var metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert.Metadatas]?]?
        public var uris: [String?]?

        public init(
            embeddings: Chroma.EmbeddingsPayload,
            ids: [String],
            documents: [String?]? = nil,
            metadatas: [[String: ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert.Metadatas]?]? = nil,
            uris: [String?]? = nil
        ) {
            self.embeddings = embeddings
            self.ids = ids
            self.documents = documents
            self.metadatas = metadatas
            self.uris = uris
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections {
    public enum Reply {}
}

extension ChromaContracts.API.Tenants.Databases.Collections.Reply {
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
        public var metadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Reply.List.Metadata]?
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
            metadata: [String: ChromaContracts.API.Tenants.Databases.Collections.Reply.List.Metadata]? = nil,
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

extension ChromaContracts.API.Tenants.Databases.Collections.Reply.List.Metadata {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Reply.List {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Create.Metadata {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Create {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Replace.NewMetadata {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Replace {
    public enum NewMetadata: Hashable, Sendable, JSON.Coded {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Add.Metadatas {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Add {
    public enum Metadatas: Hashable, Sendable, JSON.Coded {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distances": .distances
            case "documents": .documents
            case "embeddings": .embeddings
            case "metadatas": .metadatas
            case "uris": .uris
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distances: "distances"
        case .documents: "documents"
        case .embeddings: "embeddings"
        case .metadatas: "metadatas"
        case .uris: "uris"
        case .other(let value): value
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distances
        case documents
        case embeddings
        case metadatas
        case uris
        case other(String)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Query.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distances": .distances
            case "documents": .documents
            case "embeddings": .embeddings
            case "metadatas": .metadatas
            case "uris": .uris
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distances: "distances"
        case .documents: "documents"
        case .embeddings: "embeddings"
        case .metadatas: "metadatas"
        case .uris: "uris"
        case .other(let value): value
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Query {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distances
        case documents
        case embeddings
        case metadatas
        case uris
        case other(String)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Search.ReadLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "index_and_wal": .indexAndWal
            case "index_only": .indexOnly
            case "index_and_bounded_wal": .indexAndBoundedWal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexAndWal: "index_and_wal"
        case .indexOnly: "index_only"
        case .indexAndBoundedWal: "index_and_bounded_wal"
        case .other(let value): value
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Search {
    public enum ReadLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexAndWal
        case indexOnly
        case indexAndBoundedWal
        case other(String)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Update.Metadatas {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Update {
    public enum Metadatas: Hashable, Sendable, JSON.Coded {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert.Metadatas {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Request.Upsert {
    public enum Metadatas: Hashable, Sendable, JSON.Coded {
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
