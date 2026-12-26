public import Chroma_Types

extension Chroma.Path {
    public struct Auth: Sendable {
        package let contract: ChromaContracts.API
    }
}

extension Chroma.Path {
    public var auth: Chroma.Path.Auth { .init(contract: contract) }
}
