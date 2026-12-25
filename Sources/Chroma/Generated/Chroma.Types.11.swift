public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForkCountResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}
