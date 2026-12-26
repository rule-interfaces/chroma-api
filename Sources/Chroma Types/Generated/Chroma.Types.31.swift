public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCollectionRecordsPayload: Hashable, Sendable, JSON.Coded {
        public var `where`: JSON?
        public var whereDocument: JSON?
        public var ids: [String]?
        public var limit: Int32?

        public init(where: JSON? = nil, whereDocument: JSON? = nil, ids: [String]? = nil, limit: Int32? = nil) {
            self.`where` = `where`
            self.whereDocument = whereDocument
            self.ids = ids
            self.limit = limit
        }
    }
}
