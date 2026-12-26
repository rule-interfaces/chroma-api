public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HnswIndexConfig: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?
        public var efConstruction: Int64?
        public var efSearch: Int64?
        public var maxNeighbors: Int64?
        public var numThreads: Int64?
        public var resizeFactor: Double?
        public var syncThreshold: Int64?

        public init(
            batchSize: Int64? = nil,
            efConstruction: Int64? = nil,
            efSearch: Int64? = nil,
            maxNeighbors: Int64? = nil,
            numThreads: Int64? = nil,
            resizeFactor: Double? = nil,
            syncThreshold: Int64? = nil
        ) {
            self.batchSize = batchSize
            self.efConstruction = efConstruction
            self.efSearch = efSearch
            self.maxNeighbors = maxNeighbors
            self.numThreads = numThreads
            self.resizeFactor = resizeFactor
            self.syncThreshold = syncThreshold
        }
    }
}
