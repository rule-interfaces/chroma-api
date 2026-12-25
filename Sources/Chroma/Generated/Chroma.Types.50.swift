public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorIndexType: Hashable, Sendable, JSON.Coded {
        public var config: Chroma.SparseVectorIndexConfig
        public var enabled: Bool

        public init(config: Chroma.SparseVectorIndexConfig, enabled: Bool) {
            self.config = config
            self.enabled = enabled
        }
    }
}
