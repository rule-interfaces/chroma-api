#if HTTPClient
    import Byte
    import Chroma
    import Chroma_HTTP_Client
    import Chroma_Test_Support
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing

    extension Chroma.Token {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Chroma.Token.Test.Integration {
        @Test(.hang)
        func `the client sends records to Chroma's origin with the token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .created, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            }
            let chroma = Chroma.API(over: try Chroma.client(token: "secret", over: network))

            _ = try await Chroma.Path(chroma).tenant("t").database("d").collection("c").add(embeddings: .numberLists([[0.5]]), ids: ["a"], documents: ["x"])

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.trychroma.com/api/v2/tenants/t/databases/d/collections/c/add")
            #expect(request.headers[Chroma.Token.field].first?.text == "secret")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"embeddings":[[0.5]],"ids":["a"],"documents":["x"]}"#)
        }
    }
#endif
