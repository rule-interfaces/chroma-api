#if HTTPClient
    public import Chroma
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Chroma {
        public static func client(
            token: Chroma.Token,
            origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: "https://api.trychroma.com"),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Chroma.Token.field, value: try .init(token.description)))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
