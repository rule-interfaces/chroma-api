public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCollectionRecordsResponse: Hashable, Sendable, JSON.Coded {
        public var deleted: Int32?

        public init(deleted: Int32? = nil) {
            self.deleted = deleted
        }
    }
}
