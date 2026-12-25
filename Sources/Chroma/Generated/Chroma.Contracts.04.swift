public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Chroma.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Heartbeat: Heartbeat.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Chroma.Failure) -> Chroma.HeartbeatResponse
        }
    }
}

extension Chroma.API.Heartbeat: HTTP.Interface {}

extension Chroma.API.Heartbeat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/heartbeat"
    }
}
