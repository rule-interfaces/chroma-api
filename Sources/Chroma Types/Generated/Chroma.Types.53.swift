public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndexConfig: Hashable, Sendable, JSON.Coded {
        public var embeddingFunction: Chroma.EmbeddingFunctionConfiguration?
        public var hnsw: Chroma.HnswIndexConfig?
        public var sourceKey: String?
        public var space: Chroma.VectorIndexConfig.Space?
        public var spann: Chroma.SpannIndexConfig?

        public init(
            embeddingFunction: Chroma.EmbeddingFunctionConfiguration? = nil,
            hnsw: Chroma.HnswIndexConfig? = nil,
            sourceKey: String? = nil,
            space: Chroma.VectorIndexConfig.Space? = nil,
            spann: Chroma.SpannIndexConfig? = nil
        ) {
            self.embeddingFunction = embeddingFunction
            self.hnsw = hnsw
            self.sourceKey = sourceKey
            self.space = space
            self.spann = spann
        }
    }
}

extension Chroma.VectorIndexConfig.Space {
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

extension Chroma.VectorIndexConfig {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case cosine
        case ip
        case other(String)
    }
}
