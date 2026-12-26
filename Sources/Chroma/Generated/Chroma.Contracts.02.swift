public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChromaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var identity: ChromaContracts.API.Auth.Identity { get }
        }
    }
}

extension ChromaContracts.API.Auth: HTTP.Interface {}
