public import JSON
public import JSON_Macros

extension Chroma {
    public enum ConditionalTransactionOperationPayload: Hashable, Sendable, JSON.Coded {
        indirect case object(Chroma.ConditionalTransactionOperationPayload.Object)
        indirect case objectValue(Chroma.ConditionalTransactionOperationPayload.ObjectValue)
        indirect case objectValueValue(Chroma.ConditionalTransactionOperationPayload.ObjectValueValue)
        indirect case objectValueValueValue(Chroma.ConditionalTransactionOperationPayload.ObjectValueValueValue)
        case other(JSON)
        public static var coder: Chroma.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["operation"] == .string("add") { return .object(try Chroma.ConditionalTransactionOperationPayload.Object.coder.parse(json: json)) }
                    if json.isObject && json["operation"] == .string("update") { return .objectValue(try Chroma.ConditionalTransactionOperationPayload.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["operation"] == .string("upsert") { return .objectValueValue(try Chroma.ConditionalTransactionOperationPayload.ObjectValueValue.coder.parse(json: json)) }
                    if json.isObject && json["operation"] == .string("delete") {
                        return .objectValueValueValue(try Chroma.ConditionalTransactionOperationPayload.ObjectValueValueValue.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Chroma.ConditionalTransactionOperationPayload.Object.coder.json(value)
                    case .objectValue(let value): try Chroma.ConditionalTransactionOperationPayload.ObjectValue.coder.json(value)
                    case .objectValueValue(let value): try Chroma.ConditionalTransactionOperationPayload.ObjectValueValue.coder.json(value)
                    case .objectValueValueValue(let value): try Chroma.ConditionalTransactionOperationPayload.ObjectValueValueValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var payload: Chroma.AddCollectionRecordsPayload

        public init(operation: String, payload: Chroma.AddCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var payload: Chroma.UpdateCollectionRecordsPayload

        public init(operation: String, payload: Chroma.UpdateCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var payload: Chroma.UpsertCollectionRecordsPayload

        public init(operation: String, payload: Chroma.UpsertCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValue: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var payload: Chroma.DeleteCollectionRecordsPayload

        public init(operation: String, payload: Chroma.DeleteCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}
