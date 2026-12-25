public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddAttachedFunctionInputResponse: Hashable, Sendable, JSON.Coded {
        public var attachedFunction: Chroma.AttachedFunctionApiResponse
        public var created: Bool

        public init(attachedFunction: Chroma.AttachedFunctionApiResponse, created: Bool) {
            self.attachedFunction = attachedFunction
            self.created = created
        }
    }
}
