public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var defaults: Chroma.ValueTypes
        public var keys: [String: Chroma.ValueTypes]
        public var cmek: JSON?

        public init(defaults: Chroma.ValueTypes, keys: [String: Chroma.ValueTypes], cmek: JSON? = nil) {
            self.defaults = defaults
            self.keys = keys
            self.cmek = cmek
        }
    }
}
