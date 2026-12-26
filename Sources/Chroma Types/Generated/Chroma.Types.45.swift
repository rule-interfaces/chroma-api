public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringValueType: Hashable, Sendable, JSON.Coded {
        public var ftsIndex: Chroma.FtsIndexType?
        public var stringInvertedIndex: Chroma.StringInvertedIndexType?

        public init(ftsIndex: Chroma.FtsIndexType? = nil, stringInvertedIndex: Chroma.StringInvertedIndexType? = nil) {
            self.ftsIndex = ftsIndex
            self.stringInvertedIndex = stringInvertedIndex
        }
    }
}
