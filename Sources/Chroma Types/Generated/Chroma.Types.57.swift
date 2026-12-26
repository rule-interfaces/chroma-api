public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpannIndexConfig: Hashable, Sendable, JSON.Coded {
        public var centerDriftThreshold: Double?
        public var efConstruction: Int64?
        public var efSearch: Int64?
        public var initialLambda: Double?
        public var maxNeighbors: Int64?
        public var mergeThreshold: Int32?
        public var nreplicaCount: Int32?
        public var numCentersToMergeTo: Int32?
        public var numSamplesKmeans: Int64?
        public var quantize: Chroma.SpannIndexConfig.Quantize?
        public var reassignNeighborCount: Int32?
        public var searchNprobe: Int32?
        public var searchRngEpsilon: Double?
        public var searchRngFactor: Double?
        public var splitThreshold: Int32?
        public var writeNprobe: Int32?
        public var writeRngEpsilon: Double?
        public var writeRngFactor: Double?

        public init(
            centerDriftThreshold: Double? = nil,
            efConstruction: Int64? = nil,
            efSearch: Int64? = nil,
            initialLambda: Double? = nil,
            maxNeighbors: Int64? = nil,
            mergeThreshold: Int32? = nil,
            nreplicaCount: Int32? = nil,
            numCentersToMergeTo: Int32? = nil,
            numSamplesKmeans: Int64? = nil,
            quantize: Chroma.SpannIndexConfig.Quantize? = nil,
            reassignNeighborCount: Int32? = nil,
            searchNprobe: Int32? = nil,
            searchRngEpsilon: Double? = nil,
            searchRngFactor: Double? = nil,
            splitThreshold: Int32? = nil,
            writeNprobe: Int32? = nil,
            writeRngEpsilon: Double? = nil,
            writeRngFactor: Double? = nil
        ) {
            self.centerDriftThreshold = centerDriftThreshold
            self.efConstruction = efConstruction
            self.efSearch = efSearch
            self.initialLambda = initialLambda
            self.maxNeighbors = maxNeighbors
            self.mergeThreshold = mergeThreshold
            self.nreplicaCount = nreplicaCount
            self.numCentersToMergeTo = numCentersToMergeTo
            self.numSamplesKmeans = numSamplesKmeans
            self.quantize = quantize
            self.reassignNeighborCount = reassignNeighborCount
            self.searchNprobe = searchNprobe
            self.searchRngEpsilon = searchRngEpsilon
            self.searchRngFactor = searchRngFactor
            self.splitThreshold = splitThreshold
            self.writeNprobe = writeNprobe
            self.writeRngEpsilon = writeRngEpsilon
            self.writeRngFactor = writeRngFactor
        }
    }
}

extension Chroma.SpannIndexConfig.Quantize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "four_bit_rabit_q_with_u_search": .fourBitRabitQWithUSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fourBitRabitQWithUSearch: "four_bit_rabit_q_with_u_search"
        case .other(let value): value
        }
    }
}

extension Chroma.SpannIndexConfig {
    public enum Quantize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fourBitRabitQWithUSearch
        case other(String)
    }
}
