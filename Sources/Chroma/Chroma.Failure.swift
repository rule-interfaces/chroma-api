public import Chroma_Types
public import IETF_RFC_9110

extension Chroma {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, reason: String?)
        case unreachable
        case unreadable
    }
}
