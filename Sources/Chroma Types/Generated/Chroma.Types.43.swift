public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntValueType: Hashable, Sendable, JSON.Coded {
        public var intInvertedIndex: Chroma.IntInvertedIndexType?

        public init(intInvertedIndex: Chroma.IntInvertedIndexType? = nil) {
            self.intInvertedIndex = intInvertedIndex
        }
    }
}
