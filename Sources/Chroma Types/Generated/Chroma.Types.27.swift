public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedFunctionApiResponse: Hashable, Sendable, JSON.Coded {
        public var completionOffset: Int64
        public var databaseId: String
        public var functionName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var inputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var minRecordsForInvocation: Int64
        public var name: String
        public var outputCollection: String
        public var tenantId: String
        public var outputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var params: String?

        public init(
            completionOffset: Int64,
            databaseId: String,
            functionName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            inputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            minRecordsForInvocation: Int64,
            name: String,
            outputCollection: String,
            tenantId: String,
            outputCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            params: String? = nil
        ) {
            self.completionOffset = completionOffset
            self.databaseId = databaseId
            self.functionName = functionName
            self.id = id
            self.inputCollectionId = inputCollectionId
            self.minRecordsForInvocation = minRecordsForInvocation
            self.name = name
            self.outputCollection = outputCollection
            self.tenantId = tenantId
            self.outputCollectionId = outputCollectionId
            self.params = params
        }
    }
}
