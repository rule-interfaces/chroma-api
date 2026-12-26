public import Chroma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ChromaContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Chroma.Failure) -> Chroma.GetUserIdentityResponse
        }
    }
}

extension ChromaContracts.API.Auth.Identity: HTTP.Interface {}

extension ChromaContracts.API.Auth.Identity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/auth/identity"
    }
}
