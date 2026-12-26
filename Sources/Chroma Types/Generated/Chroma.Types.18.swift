public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCollectionConfiguration: Hashable, Sendable, JSON.Coded {
        public var embeddingFunction: Chroma.EmbeddingFunctionConfiguration?
        public var hnsw: Chroma.UpdateHnswConfiguration?
        public var spann: Chroma.UpdateSpannConfiguration?

        public init(embeddingFunction: Chroma.EmbeddingFunctionConfiguration? = nil, hnsw: Chroma.UpdateHnswConfiguration? = nil, spann: Chroma.UpdateSpannConfiguration? = nil) {
            self.embeddingFunction = embeddingFunction
            self.hnsw = hnsw
            self.spann = spann
        }
    }
}
