public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoolValueType: Hashable, Sendable, JSON.Coded {
        public var boolInvertedIndex: Chroma.BoolInvertedIndexType?

        public init(boolInvertedIndex: Chroma.BoolInvertedIndexType? = nil) {
            self.boolInvertedIndex = boolInvertedIndex
        }
    }
}
