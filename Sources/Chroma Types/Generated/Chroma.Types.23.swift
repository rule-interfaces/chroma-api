public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPayload: Hashable, Sendable, JSON.Coded {
        public var filter: Chroma.SearchPayload.Filter?
        public var groupBy: Chroma.SearchPayload.GroupBy?
        public var limit: Chroma.SearchPayload.Limit?
        public var rank: JSON?
        public var select: Chroma.SearchPayload.Select?

        public init(
            filter: Chroma.SearchPayload.Filter? = nil,
            groupBy: Chroma.SearchPayload.GroupBy? = nil,
            limit: Chroma.SearchPayload.Limit? = nil,
            rank: JSON? = nil,
            select: Chroma.SearchPayload.Select? = nil
        ) {
            self.filter = filter
            self.groupBy = groupBy
            self.limit = limit
            self.rank = rank
            self.select = select
        }
    }
}

extension Chroma.SearchPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var queryIds: [String]?
        public var whereClause: JSON?

        public init(queryIds: [String]? = nil, whereClause: JSON? = nil) {
            self.queryIds = queryIds
            self.whereClause = whereClause
        }
    }
}

extension Chroma.SearchPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupBy: Hashable, Sendable, JSON.Coded {
        public var aggregate: JSON?
        public var keys: [String]?

        public init(aggregate: JSON? = nil, keys: [String]? = nil) {
            self.aggregate = aggregate
            self.keys = keys
        }
    }
}

extension Chroma.SearchPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension Chroma.SearchPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Select: Hashable, Sendable, JSON.Coded {
        public var keys: [String]?

        public init(keys: [String]? = nil) {
            self.keys = keys
        }
    }
}
