extension Chroma {
    public struct Path: Sendable {
        let contract: Chroma.API
        public var auth: Chroma.Path.Auth { .init(contract: contract) }
        public var healthcheck: Chroma.Path.Healthcheck { .init(contract: contract) }
        public var heartbeat: Chroma.Path.Heartbeat { .init(contract: contract) }
        public var preFlightChecks: Chroma.Path.PreFlightChecks { .init(contract: contract) }
        public var reset: Chroma.Path.Reset { .init(contract: contract) }
        public var tenants: Chroma.Path.Tenants { .init(contract: contract) }
        public var version: Chroma.Path.Version { .init(contract: contract) }
        public func tenant(_ tenant: String) -> Chroma.Path.Tenant { .init(contract: contract, tenant: tenant) }

        public init(_ api: Chroma.API) { contract = api }
    }
}
