public import Chroma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ChromaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Chroma.Failure) -> String
        }
    }
}

extension ChromaContracts.API.Reset: HTTP.Interface {}

extension ChromaContracts.API.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reset"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Chroma.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Chroma.Failure.refusal)
    }
}
