public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Database: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var tenant: String

        public init(id: String, name: String, tenant: String) {
            self.id = id
            self.name = name
            self.tenant = tenant
        }
    }
}
