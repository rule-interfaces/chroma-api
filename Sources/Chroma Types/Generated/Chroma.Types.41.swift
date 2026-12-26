public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FloatValueType: Hashable, Sendable, JSON.Coded {
        public var floatInvertedIndex: Chroma.FloatInvertedIndexType?

        public init(floatInvertedIndex: Chroma.FloatInvertedIndexType? = nil) {
            self.floatInvertedIndex = floatInvertedIndex
        }
    }
}
