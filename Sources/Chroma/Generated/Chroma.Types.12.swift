public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachFunctionResponse: Hashable, Sendable, JSON.Coded {
        public var attachedFunction: Chroma.AttachedFunctionInfo
        public var created: Bool

        public init(attachedFunction: Chroma.AttachedFunctionInfo, created: Bool) {
            self.attachedFunction = attachedFunction
            self.created = created
        }
    }
}
