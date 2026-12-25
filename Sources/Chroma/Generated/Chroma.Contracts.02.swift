public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Chroma.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var identity: Chroma.API.Auth.Identity { get }
        }
    }
}

extension Chroma.API.Auth: HTTP.Interface {}
