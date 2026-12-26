public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorIndexConfig: Hashable, Sendable, JSON.Coded {
        public var algorithm: Chroma.SparseVectorIndexConfig.Algorithm?
        public var bm25: Bool?
        public var embeddingFunction: Chroma.EmbeddingFunctionConfiguration?
        public var sourceKey: String?

        public init(algorithm: Chroma.SparseVectorIndexConfig.Algorithm? = nil, bm25: Bool? = nil, embeddingFunction: Chroma.EmbeddingFunctionConfiguration? = nil, sourceKey: String? = nil) {
            self.algorithm = algorithm
            self.bm25 = bm25
            self.embeddingFunction = embeddingFunction
            self.sourceKey = sourceKey
        }
    }
}

extension Chroma.SparseVectorIndexConfig.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wand": .wand
            case "max_score": .maxScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wand: "wand"
        case .maxScore: "max_score"
        case .other(let value): value
        }
    }
}

extension Chroma.SparseVectorIndexConfig {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wand
        case maxScore
        case other(String)
    }
}
