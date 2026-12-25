public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension Chroma.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Chroma.Failure) -> String
        }
    }
}

extension Chroma.API.Version: HTTP.Interface {}

extension Chroma.API.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/version"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Chroma.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Chroma.Failure.refusal)
    }
}
