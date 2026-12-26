public import Chroma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func create(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create
            ) async throws(Chroma.Failure) -> Chroma.ConditionalGetResponse
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "conditional/get"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var `where`: JSON?
        public var whereDocument: JSON?
        public var ids: [String]?
        public var include: [ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create.Include]?
        public var limit: Int32?
        public var offset: Int32?
        public var readToken: Int64?

        public init(
            where: JSON? = nil,
            whereDocument: JSON? = nil,
            ids: [String]? = nil,
            include: [ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create.Include]? = nil,
            limit: Int32? = nil,
            offset: Int32? = nil,
            readToken: Int64? = nil
        ) {
            self.`where` = `where`
            self.whereDocument = whereDocument
            self.ids = ids
            self.include = include
            self.limit = limit
            self.offset = offset
            self.readToken = readToken
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create.Include {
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

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Request.Create {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distances
        case documents
        case embeddings
        case metadatas
        case uris
        case other(String)
    }
}
