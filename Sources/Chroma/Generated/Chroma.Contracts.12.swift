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
    public struct Commit: Commit.Interface, Sendable {
        public protocol Interface {
            func create(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Request.Create
            ) async throws(Chroma.Failure) -> Chroma.ConditionalCommitResult
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "conditional/commit"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Request.Create.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operations: [Chroma.ConditionalTransactionOperationPayload]
        public var readIds: [String]?
        public var readToken: Int64?

        public init(operations: [Chroma.ConditionalTransactionOperationPayload], readIds: [String]? = nil, readToken: Int64? = nil) {
            self.operations = operations
            self.readIds = readIds
            self.readToken = readToken
        }
    }
}
