public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChecklistResponse: Hashable, Sendable, JSON.Coded {
        public var maxBatchSize: Int32
        public var supportsBase64Encoding: Bool

        public init(maxBatchSize: Int32, supportsBase64Encoding: Bool) {
            self.maxBatchSize = maxBatchSize
            self.supportsBase64Encoding = supportsBase64Encoding
        }
    }
}
