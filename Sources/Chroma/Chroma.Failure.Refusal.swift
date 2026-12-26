import Byte
public import Chroma_Types
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Chroma.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Chroma.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Chroma.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Chroma.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var reason: String?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                let explanation = try Chroma.Failure.Explanation.coder.parse(content.span)
                reason = explanation.reason
            } catch {
                reason = nil
            }
        }
        input.content = nil
        return .refused(input.status, reason: reason)
    }

    public func serialize(_ output: Chroma.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard let reason else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Chroma.Failure.Explanation.coder.serialize(Chroma.Failure.Explanation(message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Chroma.Failure.Refusal: Swift.Equatable {}
extension Chroma.Failure.Refusal: Swift.Hashable {}
