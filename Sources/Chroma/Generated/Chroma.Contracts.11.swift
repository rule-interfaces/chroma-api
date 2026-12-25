public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Chroma.API.Tenants.Databases.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttachedFunctions: AttachedFunctions.Interface, Sendable {
        public protocol Interface {
            func addInput(
                tenant: String,
                database: String,
                collectionId: String,
                name: String,
                _ request: Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request.AddInput
            ) async throws(Chroma.Failure) -> Chroma.AddAttachedFunctionInputResponse
            func detach(
                tenant: String,
                database: String,
                collectionId: String,
                name: String,
                _ request: Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request.Detach
            ) async throws(Chroma.Failure) -> Chroma.DetachFunctionResponse
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.AttachedFunctions: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Collections.AttachedFunctions.AddInput: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "attached_functions"
        \.name
        "add_input"
        HTTP.Body.json(Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request.AddInput.self)
    }
}

extension Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Detach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "attached_functions"
        \.name
        "detach"
        HTTP.Body.json(Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request.Detach.self)
    }
}

extension Chroma.API.Tenants.Databases.Collections.AttachedFunctions {
    public enum Request {}
}

extension Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddInput: Hashable, Sendable, JSON.Coded {
        public var inputCollectionId: String

        public init(inputCollectionId: String) {
            self.inputCollectionId = inputCollectionId
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detach: Hashable, Sendable, JSON.Coded {
        public var deleteOutput: Bool?

        public init(deleteOutput: Bool? = nil) {
            self.deleteOutput = deleteOutput
        }
    }
}
