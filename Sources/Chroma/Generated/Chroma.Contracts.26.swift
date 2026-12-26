public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ChromaContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var auth: ChromaContracts.API.Auth { get }
            var healthcheck: ChromaContracts.API.Healthcheck { get }
            var heartbeat: ChromaContracts.API.Heartbeat { get }
            var preFlightChecks: ChromaContracts.API.PreFlightChecks { get }
            var reset: ChromaContracts.API.Reset { get }
            var tenants: ChromaContracts.API.Tenants { get }
            var version: ChromaContracts.API.Version { get }
        }
    }
}

extension ChromaContracts.API: HTTP.Interface {}
