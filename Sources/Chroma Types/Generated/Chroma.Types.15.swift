public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionConfiguration: Hashable, Sendable, JSON.Coded {
        public var embeddingFunction: Chroma.EmbeddingFunctionConfiguration?
        public var hnsw: Chroma.HnswConfiguration?
        public var spann: Chroma.SpannConfiguration?

        public init(embeddingFunction: Chroma.EmbeddingFunctionConfiguration? = nil, hnsw: Chroma.HnswConfiguration? = nil, spann: Chroma.SpannConfiguration? = nil) {
            self.embeddingFunction = embeddingFunction
            self.hnsw = hnsw
            self.spann = spann
        }
    }
}
