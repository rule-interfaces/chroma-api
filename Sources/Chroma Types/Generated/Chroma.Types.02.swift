import Coder_Macros
public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeartbeatResponse: Hashable, Sendable, JSON.Coded {
        @Named("nanosecond heartbeat")
        public var nanosecondHeartbeat: Int64

        public init(nanosecondHeartbeat: Int64) {
            self.nanosecondHeartbeat = nanosecondHeartbeat
        }
    }
}
