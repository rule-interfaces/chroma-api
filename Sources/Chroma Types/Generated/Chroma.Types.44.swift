public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorValueType: Hashable, Sendable, JSON.Coded {
        public var sparseVectorIndex: Chroma.SparseVectorIndexType?

        public init(sparseVectorIndex: Chroma.SparseVectorIndexType? = nil) {
            self.sparseVectorIndex = sparseVectorIndex
        }
    }
}
