public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedFunctionApiResponse: Hashable, Sendable, JSON.Coded {
        public var completionOffset: Int64
        public var databaseId: String
        public var functionName: String
        public var id: String
        public var inputCollectionId: String
        public var minRecordsForInvocation: Int64
        public var name: String
        public var outputCollection: String
        public var tenantId: String
        public var outputCollectionId: String?
        public var params: String?

        public init(
            completionOffset: Int64,
            databaseId: String,
            functionName: String,
            id: String,
            inputCollectionId: String,
            minRecordsForInvocation: Int64,
            name: String,
            outputCollection: String,
            tenantId: String,
            outputCollectionId: String? = nil,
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
