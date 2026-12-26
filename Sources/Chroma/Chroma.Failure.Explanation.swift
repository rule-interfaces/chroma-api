public import Chroma_Types
public import JSON
public import JSON_Macros

extension Chroma.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: String?
        public var message: String?

        public init(error: String? = nil, message: String? = nil) {
            self.error = error
            self.message = message
        }
    }
}

extension Chroma.Failure.Explanation {
    public var reason: String? { message ?? error }
}
