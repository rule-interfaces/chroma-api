public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedFunctionInfo: Hashable, Sendable, JSON.Coded {
        public var functionName: String
        public var id: String
        public var name: String

        public init(functionName: String, id: String, name: String) {
            self.functionName = functionName
            self.id = id
            self.name = name
        }
    }
}
