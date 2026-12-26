public import JSON
public import JSON_Macros

extension Chroma {
    public enum ConditionalTransactionOperationPayload: Hashable, Sendable, JSON.Coded {
        indirect case add(Chroma.ConditionalTransactionOperationPayload.Add)
        indirect case update(Chroma.ConditionalTransactionOperationPayload.Update)
        indirect case upsert(Chroma.ConditionalTransactionOperationPayload.Upsert)
        indirect case delete(Chroma.ConditionalTransactionOperationPayload.Delete)
        case other(JSON)
    }
}

extension Chroma.ConditionalTransactionOperationPayload.Add.Operation {
    public var description: String { rawValue }
}

extension Chroma.ConditionalTransactionOperationPayload.Add {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension Chroma.ConditionalTransactionOperationPayload.Update.Operation {
    public var description: String { rawValue }
}

extension Chroma.ConditionalTransactionOperationPayload.Update {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}

extension Chroma.ConditionalTransactionOperationPayload.Upsert.Operation {
    public var description: String { rawValue }
}

extension Chroma.ConditionalTransactionOperationPayload.Upsert {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upsert
    }
}

extension Chroma.ConditionalTransactionOperationPayload.Delete.Operation {
    public var description: String { rawValue }
}

extension Chroma.ConditionalTransactionOperationPayload.Delete {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    public static var coder: Chroma.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("add") { return .add(try Chroma.ConditionalTransactionOperationPayload.Add.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("update") { return .update(try Chroma.ConditionalTransactionOperationPayload.Update.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("upsert") { return .upsert(try Chroma.ConditionalTransactionOperationPayload.Upsert.coder.parse(json: json)) }
                if json.isObject && json["operation"] == .string("delete") { return .delete(try Chroma.ConditionalTransactionOperationPayload.Delete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .add(let value): try Chroma.ConditionalTransactionOperationPayload.Add.coder.json(value)
                case .update(let value): try Chroma.ConditionalTransactionOperationPayload.Update.coder.json(value)
                case .upsert(let value): try Chroma.ConditionalTransactionOperationPayload.Upsert.coder.json(value)
                case .delete(let value): try Chroma.ConditionalTransactionOperationPayload.Delete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public let operation: Chroma.ConditionalTransactionOperationPayload.Add.Operation
        public var payload: Chroma.AddCollectionRecordsPayload

        public init(payload: Chroma.AddCollectionRecordsPayload) {
            self.payload = payload
            self.operation = .add
        }

        private init(operation: Chroma.ConditionalTransactionOperationPayload.Add.Operation, payload: Chroma.AddCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let operation: Chroma.ConditionalTransactionOperationPayload.Update.Operation
        public var payload: Chroma.UpdateCollectionRecordsPayload

        public init(payload: Chroma.UpdateCollectionRecordsPayload) {
            self.payload = payload
            self.operation = .update
        }

        private init(operation: Chroma.ConditionalTransactionOperationPayload.Update.Operation, payload: Chroma.UpdateCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public let operation: Chroma.ConditionalTransactionOperationPayload.Upsert.Operation
        public var payload: Chroma.UpsertCollectionRecordsPayload

        public init(payload: Chroma.UpsertCollectionRecordsPayload) {
            self.payload = payload
            self.operation = .upsert
        }

        private init(operation: Chroma.ConditionalTransactionOperationPayload.Upsert.Operation, payload: Chroma.UpsertCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}

extension Chroma.ConditionalTransactionOperationPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let operation: Chroma.ConditionalTransactionOperationPayload.Delete.Operation
        public var payload: Chroma.DeleteCollectionRecordsPayload

        public init(payload: Chroma.DeleteCollectionRecordsPayload) {
            self.payload = payload
            self.operation = .delete
        }

        private init(operation: Chroma.ConditionalTransactionOperationPayload.Delete.Operation, payload: Chroma.DeleteCollectionRecordsPayload) {
            self.operation = operation
            self.payload = payload
        }
    }
}
