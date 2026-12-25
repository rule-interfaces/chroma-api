public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAttachedFunctionResponse: Hashable, Sendable, JSON.Coded {
        public var attachedFunction: Chroma.AttachedFunctionApiResponse

        public init(attachedFunction: Chroma.AttachedFunctionApiResponse) {
            self.attachedFunction = attachedFunction
        }
    }
}
