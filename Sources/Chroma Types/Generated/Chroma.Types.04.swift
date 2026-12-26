public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Database: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var tenant: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, tenant: String) {
            self.id = id
            self.name = name
            self.tenant = tenant
        }
    }
}
