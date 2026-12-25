public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Chroma {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var auth: Chroma.API.Auth { get }
            var healthcheck: Chroma.API.Healthcheck { get }
            var heartbeat: Chroma.API.Heartbeat { get }
            var preFlightChecks: Chroma.API.PreFlightChecks { get }
            var reset: Chroma.API.Reset { get }
            var tenants: Chroma.API.Tenants { get }
            var version: Chroma.API.Version { get }
        }
    }
}

extension Chroma.API: HTTP.Interface {}
