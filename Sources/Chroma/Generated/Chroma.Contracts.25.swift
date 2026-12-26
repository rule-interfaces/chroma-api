public import Chroma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ChromaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Chroma.Failure) -> String
        }
    }
}

extension ChromaContracts.API.Version: HTTP.Interface {}

extension ChromaContracts.API.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/version"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Chroma.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Chroma.Failure.refusal)
    }
}
