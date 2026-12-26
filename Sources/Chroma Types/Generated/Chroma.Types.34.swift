public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HnswConfiguration: Hashable, Sendable, JSON.Coded {
        public var efConstruction: Int64?
        public var efSearch: Int64?
        public var maxNeighbors: Int64?
        public var resizeFactor: Double?
        public var space: Chroma.HnswConfiguration.Space?
        public var syncThreshold: Int64?

        public init(
            efConstruction: Int64? = nil,
            efSearch: Int64? = nil,
            maxNeighbors: Int64? = nil,
            resizeFactor: Double? = nil,
            space: Chroma.HnswConfiguration.Space? = nil,
            syncThreshold: Int64? = nil
        ) {
            self.efConstruction = efConstruction
            self.efSearch = efSearch
            self.maxNeighbors = maxNeighbors
            self.resizeFactor = resizeFactor
            self.space = space
            self.syncThreshold = syncThreshold
        }
    }
}

extension Chroma.HnswConfiguration.Space {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "l2": .l2
            case "cosine": .cosine
            case "ip": .ip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .l2: "l2"
        case .cosine: "cosine"
        case .ip: "ip"
        case .other(let value): value
        }
    }
}

extension Chroma.HnswConfiguration {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case cosine
        case ip
        case other(String)
    }
}
