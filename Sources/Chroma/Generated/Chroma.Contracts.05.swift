public import Chroma_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ChromaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreFlightChecks: PreFlightChecks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Chroma.Failure) -> Chroma.ChecklistResponse
        }
    }
}

extension ChromaContracts.API.PreFlightChecks: HTTP.Interface {}

extension ChromaContracts.API.PreFlightChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/pre-flight-checks"
    }
}
