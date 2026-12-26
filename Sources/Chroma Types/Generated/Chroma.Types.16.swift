public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVector: Hashable, Sendable, JSON.Coded {
        public var indices: [Int32]
        public var values: [Double]
        public var tokens: [String]?

        public init(indices: [Int32], values: [Double], tokens: [String]? = nil) {
            self.indices = indices
            self.values = values
            self.tokens = tokens
        }
    }
}
