public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexStatusResponse: Hashable, Sendable, JSON.Coded {
        public var numIndexedOps: Int64
        public var numUnindexedOps: Int64
        public var opIndexingProgress: Double
        public var totalOps: Int64

        public init(numIndexedOps: Int64, numUnindexedOps: Int64, opIndexingProgress: Double, totalOps: Int64) {
            self.numIndexedOps = numIndexedOps
            self.numUnindexedOps = numUnindexedOps
            self.opIndexingProgress = opIndexingProgress
            self.totalOps = totalOps
        }
    }
}
