public import Chroma_Types
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension ChromaContracts.API.Tenants.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ById: ById.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String, databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Chroma.Failure) -> Chroma.Database
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.ById: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.ById.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases/by-id"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
