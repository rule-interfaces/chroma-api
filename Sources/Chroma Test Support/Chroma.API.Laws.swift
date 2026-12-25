public import Chroma

extension Chroma.API {
    @frozen
    public enum Laws {}
}

extension Chroma.API.Laws {
    public static func reads(_ call: Chroma.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Chroma.API.router)
    }
}
