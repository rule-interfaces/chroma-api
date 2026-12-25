public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Chroma.API.Tenants.Databases.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Functions: Functions.Interface, Sendable {
        public protocol Interface {
            var attach: Chroma.API.Tenants.Databases.Collections.Functions.Attach { get }
            func get(tenant: String, database: String, collectionId: String, functionName: String) async throws(Chroma.Failure) -> Chroma.GetAttachedFunctionResponse
        }
    }
}

extension Chroma.API.Tenants.Databases.Collections.Functions: HTTP.Interface {}

extension Chroma.API.Tenants.Databases.Collections.Functions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "functions"
        \.functionName
    }
}
