public import JSON
public import JSON_Macros

extension Chroma {
    public enum EmbeddingFunctionConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case object(Chroma.EmbeddingFunctionConfiguration.Object)
        indirect case objectValue(Chroma.EmbeddingFunctionConfiguration.ObjectValue)
        indirect case objectValueValue(Chroma.EmbeddingFunctionConfiguration.ObjectValueValue)
        case other(JSON)
        public static var coder: Chroma.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("known") { return .objectValue(try Chroma.EmbeddingFunctionConfiguration.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("legacy") { return .object(try Chroma.EmbeddingFunctionConfiguration.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("unknown") { return .objectValueValue(try Chroma.EmbeddingFunctionConfiguration.ObjectValueValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Chroma.EmbeddingFunctionConfiguration.Object.coder.json(value)
                    case .objectValue(let value): try Chroma.EmbeddingFunctionConfiguration.ObjectValue.coder.json(value)
                    case .objectValueValue(let value): try Chroma.EmbeddingFunctionConfiguration.ObjectValueValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var name: String
        public var type: String

        public init(config: JSON, name: String, type: String) {
            self.config = config
            self.name = name
            self.type = type
        }
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
