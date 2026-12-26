public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUserIdentityResponse: Hashable, Sendable, JSON.Coded {
        public var databases: [String]
        public var tenant: String
        public var userId: String

        public init(databases: [String], tenant: String, userId: String) {
            self.databases = databases
            self.tenant = tenant
            self.userId = userId
        }
    }
}
