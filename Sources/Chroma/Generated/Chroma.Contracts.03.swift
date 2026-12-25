public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Chroma.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Healthcheck: Healthcheck.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Chroma.Failure) -> String
        }
    }
}

extension Chroma.API.Healthcheck: HTTP.Interface {}

extension Chroma.API.Healthcheck.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/healthcheck"
    }
}
