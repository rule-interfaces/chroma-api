public import Chroma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ChromaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var databases: ChromaContracts.API.Tenants.Databases { get }
            var databasesCount: ChromaContracts.API.Tenants.DatabasesCount { get }
            func create(_ request: ChromaContracts.API.Tenants.Request.Create) async throws(Chroma.Failure) -> JSON
            func get(tenant: String) async throws(Chroma.Failure) -> Chroma.GetTenantResponse
            func update(tenant: String, _ request: ChromaContracts.API.Tenants.Request.Update) async throws(Chroma.Failure) -> JSON
        }
    }
}

extension ChromaContracts.API.Tenants: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        HTTP.Body.json(ChromaContracts.API.Tenants.Request.Create.self)
    }
}

extension ChromaContracts.API.Tenants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
    }
}

extension ChromaContracts.API.Tenants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/tenants"
        \.tenant
        HTTP.Body.json(ChromaContracts.API.Tenants.Request.Update.self)
    }
}

extension ChromaContracts.API.Tenants {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension ChromaContracts.API.Tenants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var resourceName: String

        public init(resourceName: String) {
            self.resourceName = resourceName
        }
    }
}
