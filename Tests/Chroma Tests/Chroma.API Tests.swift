import Byte
import Chroma
import Chroma_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Interface
import Interface_Test_Support
import JSON
import Standard_Library_Extensions_Test_Support
import Testing

extension Chroma.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Chroma.API.Test.Unit {
    static func answering(_ status: HTTP.Status, _ body: String) -> Chroma.API {
        Chroma.API(sending: { _ in
            HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })
    }

    static func read<Value: JSON.Coded>(_: Value.Type = Value.self, _ text: String) throws -> (value: Value, again: Value) {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        let value = try Value.coder.parse(json: try JSON.coder.parse(bytes.span))
        return (value, try Value.coder.parse(json: try Value.coder.json(value)))
    }

    @Test
    func `the example of a tenant reads and writes`() throws {
        let tenant = try Self.read(Chroma.GetTenantResponse.self, #"{"name":"1e30d217-3d78-4f8c-b244-79381dc6a254","resource_name":null}"#)

        #expect(tenant.value.name == "1e30d217-3d78-4f8c-b244-79381dc6a254")
        #expect(tenant.value == tenant.again)
    }

    @Test
    func `the example of a new collection reads and writes`() throws {
        let request = try Self.read(
            Chroma.API.Tenants.Databases.Collections.Request.Create.self,
            #"{"configuration":null,"get_or_create":false,"metadata":{"key":"value"},"name":"my_collection","schema":null}"#
        )

        #expect(request.value.name == "my_collection")
        #expect(request.value.getOrCreate == false)
        #expect(request.value == request.again)
    }

    @Test
    func `the examples of a change, a query, a search and a function read and write`() throws {
        let replace = try Self.read(Chroma.API.Tenants.Databases.Collections.Request.Replace.self, #"{"new_configuration":null,"new_metadata":{"key":"value"},"new_name":"updated_collection_name"}"#)
        let attach = try Self.read(
            Chroma.API.Tenants.Databases.Collections.Functions.Attach.Request.Create.self,
            #"{"function_id":"f","name":"my_function","output_collection":"output_collection_name","params":{}}"#
        )
        let query = try Self.read(Chroma.API.Tenants.Databases.Collections.Request.Query.self, #"{"include":["documents","metadatas","distances"],"n_results":10,"query_embeddings":[[0.1,0.2,0.3]]}"#)
        let search = try Self.read(Chroma.API.Tenants.Databases.Collections.Request.Search.self, #"{"read_level":"IndexAndWal","searches":[{"n_results":10,"query_embeddings":[[0.1,0.2,0.3]]}]}"#)

        #expect(replace.value.newName == "updated_collection_name")
        #expect(replace.value == replace.again)
        #expect(attach.value == attach.again)
        #expect(query.value == query.again)
        #expect(search.value == search.again)
    }

    @Test
    func `the example of records read from a collection reads and writes`() throws {
        let records = try Self.read(
            Chroma.GetResponse.self,
            #"{"documents":["Document 1",null],"embeddings":[[0.1,0.2,0.3],[0.4,0.5,0.6]],"ids":["record1","record2"],"include":["documents","metadatas","embeddings"],"metadatas":[{"key":"value"},null],"uris":null}"#
        )

        #expect(records.value.ids == ["record1", "record2"])
        #expect(records.value == records.again)
    }

    @Test
    func `embeddings are read as numbers or as Base64 text`() throws {
        let numbers = try Self.read(Chroma.EmbeddingsPayload.self, "[[0.5,1.5]]")
        let texts = try Self.read(Chroma.EmbeddingsPayload.self, #"["AAAAPw=="]"#)

        #expect(numbers.value == .numberLists([[0.5, 1.5]]))
        #expect(texts.value == .textList(["AAAAPw=="]))
        #expect(texts.value == texts.again)
    }

    @Test(.hang)
    func `a refusal is the status and words Chroma answered`() async {
        let chroma = Self.answering(.notFound, #"{"error":"NotFoundError","message":"Collection does not exist."}"#)

        await #expect(throws: Chroma.Failure.refused(.notFound, reason: "Collection does not exist.")) {
            _ = try await Chroma.Path(chroma).tenant("t").database("d").collection("c").get()
        }
    }

    struct Offline: Swift.Error {}

    @Test(.hang)
    func `a client that gets no answer is unreachable, and one that gets other bytes cannot read them`() async {
        let offline = Chroma.API(sending: { _ in throw Offline() })
        await #expect(throws: Chroma.Failure.unreachable) {
            _ = try await Chroma.Path(offline).tenant("t").database("d").collection("c").get()
        }
        let garbled = Self.answering(.ok, "{")
        await #expect(throws: Chroma.Failure.unreadable) {
            _ = try await Chroma.Path(garbled).tenant("t").database("d").collection("c").get()
        }
    }

    @Test
    func `a refusal is written as the response it is read from`() throws {
        for failure in [Chroma.Failure.refused(.notFound, reason: "gone"), .refused(.notFound, reason: nil)] {
            var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
            try Chroma.Failure.refusal.serialize(failure, into: &response)
            #expect(try Chroma.Failure.refusal.parse(&response) == failure)
        }
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        #expect(throws: HTTP.Router.Error.self) { try Chroma.Failure.refusal.serialize(.unreachable, into: &response) }
    }

    @Test
    func `a token from text is the token written as a literal`() {
        let text = "secret"
        #expect(Chroma.Token(text) == "secret")
    }
}
