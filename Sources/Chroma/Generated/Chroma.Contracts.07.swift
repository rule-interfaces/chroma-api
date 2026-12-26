public import Chroma_Types
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension ChromaContracts.API.Tenants.Databases.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func create(tenant: String, _ request: ChromaContracts.API.Tenants.Databases.Batch.Get.Request.Create) async throws(Chroma.Failure) -> [Chroma.Database]
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Batch.Get: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Batch.Get.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases/batch/get"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Batch.Get.Request.Create.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Batch.Get {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Batch.Get.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.ids = ids
        }
    }
}
