public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSpannConfiguration: Hashable, Sendable, JSON.Coded {
        public var efSearch: Int64?
        public var searchNprobe: Int64?

        public init(efSearch: Int64? = nil, searchNprobe: Int64? = nil) {
            self.efSearch = efSearch
            self.searchNprobe = searchNprobe
        }
    }
}
