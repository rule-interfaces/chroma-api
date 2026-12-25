public import JSON

extension Chroma {
    public enum UpdateEmbeddingsPayload: Hashable, Sendable, JSON.Coded {
        indirect case list([[Double]?])
        indirect case listValue([String?])
        case other(JSON)
        public static var coder: Chroma.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(JSON.Optional(JSON.Array(Double.coder))).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValue(try JSON.Array(JSON.Optional(String.coder)).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(JSON.Optional(JSON.Array(Double.coder))).json(value)
                    case .listValue(let value): try JSON.Array(JSON.Optional(String.coder)).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
