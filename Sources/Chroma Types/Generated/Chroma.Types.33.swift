public import JSON
public import JSON_Macros

extension Chroma {
    public enum EmbeddingFunctionConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case legacy(Chroma.EmbeddingFunctionConfiguration.Legacy)
        indirect case known(Chroma.EmbeddingFunctionConfiguration.Known)
        indirect case unknown(Chroma.EmbeddingFunctionConfiguration.Unknown)
        case other(JSON)
    }
}

extension Chroma.EmbeddingFunctionConfiguration.Legacy.TypeValue {
    public var description: String { rawValue }
}

extension Chroma.EmbeddingFunctionConfiguration.Legacy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legacy
    }
}

extension Chroma.EmbeddingFunctionConfiguration.Known.TypeValue {
    public var description: String { rawValue }
}

extension Chroma.EmbeddingFunctionConfiguration.Known {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case known
    }
}

extension Chroma.EmbeddingFunctionConfiguration.Unknown.TypeValue {
    public var description: String { rawValue }
}

extension Chroma.EmbeddingFunctionConfiguration.Unknown {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    public static var coder: Chroma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("known") { return .known(try Chroma.EmbeddingFunctionConfiguration.Known.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("legacy") { return .legacy(try Chroma.EmbeddingFunctionConfiguration.Legacy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .unknown(try Chroma.EmbeddingFunctionConfiguration.Unknown.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .legacy(let value): try Chroma.EmbeddingFunctionConfiguration.Legacy.coder.json(value)
                case .known(let value): try Chroma.EmbeddingFunctionConfiguration.Known.coder.json(value)
                case .unknown(let value): try Chroma.EmbeddingFunctionConfiguration.Unknown.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Legacy: Hashable, Sendable, JSON.Coded {
        public let type: Chroma.EmbeddingFunctionConfiguration.Legacy.TypeValue

        public init() {
            self.type = .legacy
        }

        private init(type: Chroma.EmbeddingFunctionConfiguration.Legacy.TypeValue) {
            self.type = type
        }
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Known: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var name: String
        public let type: Chroma.EmbeddingFunctionConfiguration.Known.TypeValue

        public init(config: JSON, name: String) {
            self.config = config
            self.name = name
            self.type = .known
        }

        private init(config: JSON, name: String, type: Chroma.EmbeddingFunctionConfiguration.Known.TypeValue) {
            self.config = config
            self.name = name
            self.type = type
        }
    }
}

extension Chroma.EmbeddingFunctionConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unknown: Hashable, Sendable, JSON.Coded {
        public let type: Chroma.EmbeddingFunctionConfiguration.Unknown.TypeValue

        public init() {
            self.type = .unknown
        }

        private init(type: Chroma.EmbeddingFunctionConfiguration.Unknown.TypeValue) {
            self.type = type
        }
    }
}
