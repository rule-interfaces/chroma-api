import Coder_Macros
public import JSON
public import JSON_Macros

extension Chroma {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case document(String)
        indirect case embedding(String)
        indirect case metadata(String)
        indirect case score(String)
        indirect case object(Chroma.Key.Object)
        case other(JSON)
        public static var coder: Chroma.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Chroma.has(json, ["MetadataField"]) { return .object(try Chroma.Key.Object.coder.parse(json: json)) }
                    if json.isString && [.string("Document")].contains(json) { return .document(try String.coder.parse(json: json)) }
                    if json.isString && [.string("Embedding")].contains(json) { return .embedding(try String.coder.parse(json: json)) }
                    if json.isString && [.string("Metadata")].contains(json) { return .metadata(try String.coder.parse(json: json)) }
                    if json.isString && [.string("Score")].contains(json) { return .score(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .document(let value): try String.coder.json(value)
                    case .embedding(let value): try String.coder.json(value)
                    case .metadata(let value): try String.coder.json(value)
                    case .score(let value): try String.coder.json(value)
                    case .object(let value): try Chroma.Key.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Chroma.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("MetadataField")
        public var metadataField: String

        public init(metadataField: String) {
            self.metadataField = metadataField
        }
    }
}
