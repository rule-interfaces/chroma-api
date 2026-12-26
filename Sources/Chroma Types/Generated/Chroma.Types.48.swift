public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndexType: Hashable, Sendable, JSON.Coded {
        public var config: Chroma.VectorIndexConfig
        public var enabled: Bool

        public init(config: Chroma.VectorIndexConfig, enabled: Bool) {
            self.config = config
            self.enabled = enabled
        }
    }
}
