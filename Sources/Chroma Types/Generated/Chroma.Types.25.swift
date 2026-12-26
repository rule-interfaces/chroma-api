public import JSON

extension Chroma {
    public enum UpdateEmbeddingsPayload: Hashable, Sendable, JSON.Coded {
        indirect case numberLists([[Double]?])
        indirect case textList([String?])
        case other(JSON)
    }
}

extension Chroma.UpdateEmbeddingsPayload {
    public static var coder: Chroma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberLists(try JSON.Array(JSON.Optional(JSON.Array(Double.coder))).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .textList(try JSON.Array(JSON.Optional(String.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .numberLists(let value): try JSON.Array(JSON.Optional(JSON.Array(Double.coder))).json(value)
                case .textList(let value): try JSON.Array(JSON.Optional(String.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
