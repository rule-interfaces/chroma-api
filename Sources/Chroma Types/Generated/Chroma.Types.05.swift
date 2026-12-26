public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collection: Hashable, Sendable, JSON.Coded {
        public var configurationJson: Chroma.CollectionConfiguration
        public var database: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var logPosition: Int64
        public var name: String
        public var tenant: String
        public var version: Int32
        public var dimension: Int32?
        public var metadata: [String: Chroma.Collection.Metadata]?
        public var schema: Chroma.Schema?

        public init(
            configurationJson: Chroma.CollectionConfiguration,
            database: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            logPosition: Int64,
            name: String,
            tenant: String,
            version: Int32,
            dimension: Int32? = nil,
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

extension Chroma.Collection.Metadata {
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

extension Chroma.Collection {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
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
