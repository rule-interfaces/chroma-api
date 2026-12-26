public import Chroma_Types

extension Chroma {
    public struct Path: Sendable {
        package let contract: ChromaContracts.API

        public init(_ api: ChromaContracts.API) { contract = api }
    }
}
