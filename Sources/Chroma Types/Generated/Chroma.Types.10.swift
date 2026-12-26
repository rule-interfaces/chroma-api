public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalGetResponse: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public var include: [Chroma.ConditionalGetResponse.Include]
        public var readToken: Int64
        public var documents: [String?]?
        public var embeddings: [[Double]]?
        public var metadatas: [[String: Chroma.ConditionalGetResponse.Metadatas]?]?
        public var uris: [String?]?

        public init(
            ids: [String],
            include: [Chroma.ConditionalGetResponse.Include],
            readToken: Int64,
            documents: [String?]? = nil,
            embeddings: [[Double]]? = nil,
            metadatas: [[String: Chroma.ConditionalGetResponse.Metadatas]?]? = nil,
            uris: [String?]? = nil
        ) {
            self.ids = ids
            self.include = include
            self.readToken = readToken
            self.documents = documents
            self.embeddings = embeddings
            self.metadatas = metadatas
            self.uris = uris
        }
    }
}

extension Chroma.ConditionalGetResponse.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distances": .distances
            case "documents": .documents
            case "embeddings": .embeddings
            case "metadatas": .metadatas
            case "uris": .uris
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distances: "distances"
        case .documents: "documents"
        case .embeddings: "embeddings"
        case .metadatas: "metadatas"
        case .uris: "uris"
        case .other(let value): value
        }
    }
}

extension Chroma.ConditionalGetResponse.Metadatas {
    public static var coder: Chroma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Chroma.has(json, ["indices", "values"]) { return .sparseVector(try Chroma.SparseVector.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .flagList(try JSON.Array(Bool.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .numberList(try JSON.Array(Double.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .textList(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .sparseVector(let value): try Chroma.SparseVector.coder.json(value)
                case .flagList(let value): try JSON.Array(Bool.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Chroma.ConditionalGetResponse {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distances
        case documents
        case embeddings
        case metadatas
        case uris
        case other(String)
    }
}

extension Chroma.ConditionalGetResponse {
    public enum Metadatas: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case text(String)
        indirect case sparseVector(Chroma.SparseVector)
        indirect case flagList([Bool])
        indirect case integerList([Int64])
        indirect case numberList([Double])
        indirect case textList([String])
        case other(JSON)
    }
}
