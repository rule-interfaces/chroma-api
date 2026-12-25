public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collection: Hashable, Sendable, JSON.Coded {
        public var configurationJson: Chroma.CollectionConfiguration
        public var database: String
        public var id: String
        public var logPosition: Int64
        public var name: String
        public var tenant: String
        public var version: Int64
        public var dimension: Int64?
        public var metadata: [String: Chroma.Collection.Metadata]?
        public var schema: Chroma.Schema?

        public init(
            configurationJson: Chroma.CollectionConfiguration,
            database: String,
            id: String,
            logPosition: Int64,
            name: String,
            tenant: String,
            version: Int64,
            dimension: Int64? = nil,
            metadata: [String: Chroma.Collection.Metadata]? = nil,
            schema: Chroma.Schema? = nil
        ) {
            self.configurationJson = configurationJson
            self.database = database
            self.id = id
            self.logPosition = logPosition
            self.name = name
            self.tenant = tenant
            self.version = version
            self.dimension = dimension
            self.metadata = metadata
            self.schema = schema
        }
    }
}

extension Chroma.Collection {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case text(String)
        indirect case sparseVector(Chroma.SparseVector)
        indirect case list([Bool])
        indirect case listValue([Int64])
        indirect case listValueValue([Double])
        indirect case listValueValueValue([String])
        case other(JSON)
        public static var coder: Chroma.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Chroma.has(json, ["indices", "values"]) { return .sparseVector(try Chroma.SparseVector.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isNumber {
                        do throws(JSON.Error) { return .integer(try Int64.coder.parse(json: json)) } catch {}
                    }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(Bool.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray {
                        do throws(JSON.Error) { return .listValue(try JSON.Array(Int64.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray {
                        do throws(JSON.Error) { return .listValueValue(try JSON.Array(Double.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValueValueValue(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .flag(let value): try Bool.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .sparseVector(let value): try Chroma.SparseVector.coder.json(value)
                    case .list(let value): try JSON.Array(Bool.coder).json(value)
                    case .listValue(let value): try JSON.Array(Int64.coder).json(value)
                    case .listValueValue(let value): try JSON.Array(Double.coder).json(value)
                    case .listValueValueValue(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
