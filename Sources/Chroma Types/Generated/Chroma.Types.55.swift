public import JSON
public import JSON_Macros

extension Chroma {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FtsIndexConfig: Hashable, Sendable, JSON.Coded {
        public var algorithm: Chroma.FtsIndexConfig.Algorithm?

        public init(algorithm: Chroma.FtsIndexConfig.Algorithm? = nil) {
            self.algorithm = algorithm
        }
    }
}

extension Chroma.FtsIndexConfig.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trigram": .trigram
            case "token_bitmap": .tokenBitmap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trigram: "trigram"
        case .tokenBitmap: "token_bitmap"
        case .other(let value): value
        }
    }
}

extension Chroma.FtsIndexConfig {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigram
        case tokenBitmap
        case other(String)
    }
}
