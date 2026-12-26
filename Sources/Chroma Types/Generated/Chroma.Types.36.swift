public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueTypes: Hashable, Sendable, JSON.Coded {
        public var bool: Chroma.BoolValueType?
        public var float: Chroma.FloatValueType?
        public var floatList: Chroma.FloatListValueType?
        public var int: Chroma.IntValueType?
        public var sparseVector: Chroma.SparseVectorValueType?
        public var string: Chroma.StringValueType?

        public init(
            bool: Chroma.BoolValueType? = nil,
            float: Chroma.FloatValueType? = nil,
            floatList: Chroma.FloatListValueType? = nil,
            int: Chroma.IntValueType? = nil,
            sparseVector: Chroma.SparseVectorValueType? = nil,
            string: Chroma.StringValueType? = nil
        ) {
            self.bool = bool
            self.float = float
            self.floatList = floatList
            self.int = int
            self.sparseVector = sparseVector
            self.string = string
        }
    }
}
