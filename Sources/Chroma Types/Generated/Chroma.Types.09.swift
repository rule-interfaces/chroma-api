public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalCommitResult: Hashable, Sendable, JSON.Coded {
        public var recordCount: Int64
        public var firstInsertedRecordOffset: Int64?

        public init(recordCount: Int64, firstInsertedRecordOffset: Int64? = nil) {
            self.recordCount = recordCount
            self.firstInsertedRecordOffset = firstInsertedRecordOffset
        }
    }
}
