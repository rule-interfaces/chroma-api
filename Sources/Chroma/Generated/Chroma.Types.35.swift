public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpannConfiguration: Hashable, Sendable, JSON.Coded {
        public var efConstruction: Int64?
        public var efSearch: Int64?
        public var maxNeighbors: Int64?
        public var mergeThreshold: Int64?
        public var reassignNeighborCount: Int64?
        public var searchNprobe: Int64?
        public var space: Chroma.SpannConfiguration.Space?
        public var splitThreshold: Int64?
        public var writeNprobe: Int64?

        public init(
            efConstruction: Int64? = nil,
            efSearch: Int64? = nil,
            maxNeighbors: Int64? = nil,
            mergeThreshold: Int64? = nil,
            reassignNeighborCount: Int64? = nil,
            searchNprobe: Int64? = nil,
            space: Chroma.SpannConfiguration.Space? = nil,
            splitThreshold: Int64? = nil,
            writeNprobe: Int64? = nil
        ) {
            self.efConstruction = efConstruction
            self.efSearch = efSearch
            self.maxNeighbors = maxNeighbors
            self.mergeThreshold = mergeThreshold
            self.reassignNeighborCount = reassignNeighborCount
            self.searchNprobe = searchNprobe
            self.space = space
            self.splitThreshold = splitThreshold
            self.writeNprobe = writeNprobe
        }
    }
}

extension Chroma.SpannConfiguration {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case l2
        case cosine
        case ip
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "l2": .l2
                case "cosine": .cosine
                case "ip": .ip
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .l2: "l2"
            case .cosine: "cosine"
            case .ip: "ip"
            case .other(let value): value
            }
        }
    }
}
