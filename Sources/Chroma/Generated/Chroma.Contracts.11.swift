public import Chroma_Types
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension ChromaContracts.API.Tenants.Databases.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttachedFunctions: AttachedFunctions.Interface, Sendable {
        public protocol Interface {
            func addInput(
                tenant: String,
                database: String,
                collectionId: String,
                name: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request.AddInput
            ) async throws(Chroma.Failure) -> Chroma.AddAttachedFunctionInputResponse
            func detach(
                tenant: String,
                database: String,
                collectionId: String,
                name: String,
                _ request: ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request.Detach
            ) async throws(Chroma.Failure) -> Chroma.DetachFunctionResponse
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions: HTTP.Interface {}

extension ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.AddInput: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "attached_functions"
        \.name
        "add_input"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request.AddInput.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Detach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tenants"
        \.tenant
        "databases"
        \.database
        "collections"
        \.collectionId
        "attached_functions"
        \.name
        "detach"
        HTTP.Body.json(ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request.Detach.self)
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions {
    public enum Request {}
}

extension ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddInput: Hashable, Sendable, JSON.Coded {
        public var inputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(inputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.inputCollectionId = inputCollectionId
        }
    }
}

extension ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Detach: Hashable, Sendable, JSON.Coded {
        public var deleteOutput: Bool?

        public init(deleteOutput: Bool? = nil) {
            self.deleteOutput = deleteOutput
        }
    }
}
