public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringInvertedIndexType: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var enabled: Bool

        public init(config: JSON, enabled: Bool) {
            self.config = config
            self.enabled = enabled
        }
    }
}
