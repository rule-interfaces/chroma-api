public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FloatListValueType: Hashable, Sendable, JSON.Coded {
        public var vectorIndex: Chroma.VectorIndexType?

        public init(vectorIndex: Chroma.VectorIndexType? = nil) {
            self.vectorIndex = vectorIndex
        }
    }
}
