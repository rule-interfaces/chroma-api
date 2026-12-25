public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Chroma.API.Tenants.Databases.Collections.Functions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attach: Attach.Interface, Sendable {
        public protocol Interface {
            func create(
                tenant: String,
                database: String,
                collectionId: String,
                _ request: Chroma.API.Tenants.Databases.Collections.Functions.Attach.Request.Create
            ) async throws(Chroma.Failure) -> Chroma.AttachFunctionResponse
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.Functions.Attach: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Collections.Functions.Attach.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "functions/attach"
        HTTP.Body.json(Chroma.API.Tenants.Databases.Collections.Functions.Attach.Request.Create.self)
    }
}

extension Chroma.API.Tenants.Databases.Collections.Functions.Attach {
    public enum Request {}
}

extension Chroma.API.Tenants.Databases.Collections.Functions.Attach.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var functionId: String
        public var name: String
        public var outputCollection: String
        public var params: JSON?

        public init(functionId: String, name: String, outputCollection: String, params: JSON? = nil) {
            self.functionId = functionId
            self.name = name
            self.outputCollection = outputCollection
            self.params = params
        }
    }
}
