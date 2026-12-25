public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension Chroma.API.Tenants {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DatabasesCount: DatabasesCount.Interface, Sendable {
        public protocol Interface {
            func get(tenant: String) async throws(Chroma.Failure) -> String
        }
    }
}

extension Chroma.API.Tenants.DatabasesCount: HTTP.Interface {}

extension Chroma.API.Tenants.DatabasesCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases_count"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Chroma.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Chroma.Failure.refusal)
    }
}
