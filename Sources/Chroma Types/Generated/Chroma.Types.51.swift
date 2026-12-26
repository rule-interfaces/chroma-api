public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FtsIndexType: Hashable, Sendable, JSON.Coded {
        public var config: Chroma.FtsIndexConfig
        public var enabled: Bool

        public init(config: Chroma.FtsIndexConfig, enabled: Bool) {
            self.config = config
            self.enabled = enabled
        }
    }
}
