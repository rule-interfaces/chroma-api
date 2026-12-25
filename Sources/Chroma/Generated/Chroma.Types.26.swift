public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTenantResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var resourceName: String?

        public init(name: String, resourceName: String? = nil) {
            self.name = name
            self.resourceName = resourceName
        }
    }
}
