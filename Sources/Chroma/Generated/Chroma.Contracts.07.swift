public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Chroma.API.Tenants.Databases.Batch {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func create(tenant: String, _ request: Chroma.API.Tenants.Databases.Batch.Get.Request.Create) async throws(Chroma.Failure) -> [Chroma.Database]
        }
    }
}

extension Chroma.API.Tenants.Databases.Batch.Get: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Batch.Get.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases/batch/get"
        HTTP.Body.json(Chroma.API.Tenants.Databases.Batch.Get.Request.Create.self)
    }
}

extension Chroma.API.Tenants.Databases.Batch.Get {
    public enum Request {}
}

extension Chroma.API.Tenants.Databases.Batch.Get.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}
