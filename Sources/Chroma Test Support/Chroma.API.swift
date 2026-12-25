public import Chroma

extension Chroma.API {
    public static func served(_ api: Chroma.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
