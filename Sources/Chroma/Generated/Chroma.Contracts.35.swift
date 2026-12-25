public import JSON

extension Chroma.Path {
    public struct Tenant: Sendable {
        let contract: Chroma.API
        let tenant: String
        public var databases: Chroma.Path.Tenant.Databases { .init(contract: contract, tenant: tenant) }
        public var databasesCount: Chroma.Path.Tenant.DatabasesCount { .init(contract: contract, tenant: tenant) }
        public func database(_ database: String) -> Chroma.Path.Tenant.Database { .init(contract: contract, tenant: tenant, database: database) }
        public func get() async throws(Chroma.Failure) -> Chroma.GetTenantResponse { try await self.contract.tenants.get(tenant: self.tenant) }
        public func update(resourceName: String) async throws(Chroma.Failure) -> JSON {
            try await self.contract.tenants.update(tenant: self.tenant, Chroma.API.Tenants.Request.Update(resourceName: resourceName))
        }

        public struct Databases: Sendable {
            let contract: Chroma.API
            let tenant: String
            public var batch: Chroma.Path.Tenant.Databases.Batch { .init(contract: contract, tenant: tenant) }
            public var byId: Chroma.Path.Tenant.Databases.ById { .init(contract: contract, tenant: tenant) }
            public func database(_ databaseId: String) -> Chroma.Path.Tenant.Databases.Database { .init(contract: contract, tenant: tenant, databaseId: databaseId) }
            public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Chroma.Failure) -> [Chroma.API.Tenants.Databases.Reply.List] {
                try await self.contract.tenants.databases.list(tenant: self.tenant, Chroma.API.Tenants.Databases.Request.ListQuery(limit: limit, offset: offset))
            }
            public func create(name: String) async throws(Chroma.Failure) -> JSON {
                try await self.contract.tenants.databases.create(tenant: self.tenant, Chroma.API.Tenants.Databases.Request.Create(name: name))
            }

            public struct Batch: Sendable {
                let contract: Chroma.API
                let tenant: String
                public var get: Chroma.Path.Tenant.Databases.Batch.Get { .init(contract: contract, tenant: tenant) }

                public struct Get: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    public func create(ids: [String]) async throws(Chroma.Failure) -> [Chroma.Database] {
                        try await self.contract.tenants.databases.batch.get.create(tenant: self.tenant, Chroma.API.Tenants.Databases.Batch.Get.Request.Create(ids: ids))
                    }
                }
            }

            public struct ById: Sendable {
                let contract: Chroma.API
                let tenant: String
            }

            public struct Database: Sendable {
                let contract: Chroma.API
                let tenant: String
                let databaseId: String
                public func get() async throws(Chroma.Failure) -> Chroma.Database { try await self.contract.tenants.databases.byId.get(tenant: self.tenant, databaseId: self.databaseId) }
            }
        }

        public struct DatabasesCount: Sendable {
            let contract: Chroma.API
            let tenant: String
            public func get() async throws(Chroma.Failure) -> String { try await self.contract.tenants.databasesCount.get(tenant: self.tenant) }
        }

        public struct Database: Sendable {
            let contract: Chroma.API
            let tenant: String
            let database: String
            public var collections: Chroma.Path.Tenant.Database.Collections { .init(contract: contract, tenant: tenant, database: database) }
            public var collectionsCount: Chroma.Path.Tenant.Database.CollectionsCount { .init(contract: contract, tenant: tenant, database: database) }
            public func collection(_ collectionId: String) -> Chroma.Path.Tenant.Database.Collection { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
            public func get() async throws(Chroma.Failure) -> Chroma.Database { try await self.contract.tenants.databases.get(tenant: self.tenant, database: self.database) }
            public func delete() async throws(Chroma.Failure) -> JSON { try await self.contract.tenants.databases.delete(tenant: self.tenant, database: self.database) }

            public struct Collections: Sendable {
                let contract: Chroma.API
                let tenant: String
                let database: String
                public var byId: Chroma.Path.Tenant.Database.Collections.ById { .init(contract: contract, tenant: tenant, database: database) }
                public func collection(_ collectionId: String) -> Chroma.Path.Tenant.Database.Collections.Collection {
                    .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId)
                }
                public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Chroma.Failure) -> [Chroma.API.Tenants.Databases.Collections.Reply.List] {
                    try await self.contract.tenants.databases.collections.list(
                        tenant: self.tenant,
                        database: self.database,
                        Chroma.API.Tenants.Databases.Collections.Request.ListQuery(limit: limit, offset: offset)
                    )
                }
                public func create(
                    name: String,
                    configuration: Chroma.CollectionConfiguration? = nil,
                    getOrCreate: Bool? = nil,
                    metadata: [String: Chroma.API.Tenants.Databases.Collections.Request.Create.Metadata]? = nil,
                    schema: Chroma.Schema? = nil
                ) async throws(Chroma.Failure) -> Chroma.Collection {
                    try await self.contract.tenants.databases.collections.create(
                        tenant: self.tenant,
                        database: self.database,
                        Chroma.API.Tenants.Databases.Collections.Request.Create(name: name, configuration: configuration, getOrCreate: getOrCreate, metadata: metadata, schema: schema)
                    )
                }

                public struct ById: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                }

                public struct Collection: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public func get() async throws(Chroma.Failure) -> Chroma.Collection {
                        try await self.contract.tenants.databases.collections.byId.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
                    }
                }
            }

            public struct CollectionsCount: Sendable {
                let contract: Chroma.API
                let tenant: String
                let database: String
                public func get() async throws(Chroma.Failure) -> Int64 { try await self.contract.tenants.databases.collectionsCount.get(tenant: self.tenant, database: self.database) }
            }

            public struct Collection: Sendable {
                let contract: Chroma.API
                let tenant: String
                let database: String
                let collectionId: String
                public var attachedFunctions: Chroma.Path.Tenant.Database.Collection.AttachedFunctions { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                public var conditional: Chroma.Path.Tenant.Database.Collection.Conditional { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                public var count: Chroma.Path.Tenant.Database.Collection.Count { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                public var forkCount: Chroma.Path.Tenant.Database.Collection.ForkCount { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                public var functions: Chroma.Path.Tenant.Database.Collection.Functions { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                public var indexingStatus: Chroma.Path.Tenant.Database.Collection.IndexingStatus { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                public func function(_ functionName: String) -> Chroma.Path.Tenant.Database.Collection.Function {
                    .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId, functionName: functionName)
                }
                public func get() async throws(Chroma.Failure) -> Chroma.Collection {
                    try await self.contract.tenants.databases.collections.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
                }
                public func replace(
                    newConfiguration: Chroma.UpdateCollectionConfiguration? = nil,
                    newMetadata: [String: Chroma.API.Tenants.Databases.Collections.Request.Replace.NewMetadata]? = nil,
                    newName: String? = nil
                ) async throws(Chroma.Failure) -> JSON {
                    try await self.contract.tenants.databases.collections.replace(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.Replace(newConfiguration: newConfiguration, newMetadata: newMetadata, newName: newName)
                    )
                }
                public func delete() async throws(Chroma.Failure) -> JSON {
                    try await self.contract.tenants.databases.collections.delete(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
                }
                public func add(
                    embeddings: Chroma.EmbeddingsPayload,
                    ids: [String],
                    documents: [String?]? = nil,
                    metadatas: [[String: Chroma.API.Tenants.Databases.Collections.Request.Add.Metadatas]?]? = nil,
                    uris: [String?]? = nil
                ) async throws(Chroma.Failure) -> JSON {
                    try await self.contract.tenants.databases.collections.add(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.Add(embeddings: embeddings, ids: ids, documents: documents, metadatas: metadatas, uris: uris)
                    )
                }
                public func delete(where: JSON? = nil, whereDocument: JSON? = nil, ids: [String]? = nil, limit: Int64? = nil) async throws(Chroma.Failure) -> Chroma.DeleteCollectionRecordsResponse {
                    try await self.contract.tenants.databases.collections.delete(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.DeleteTenantDatabaseCollectionIdRequest(where: `where`, whereDocument: whereDocument, ids: ids, limit: limit)
                    )
                }
                public func fork(newName: String) async throws(Chroma.Failure) -> Chroma.Collection {
                    try await self.contract.tenants.databases.collections.fork(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.Fork(newName: newName)
                    )
                }
                public func get(
                    where: JSON? = nil,
                    whereDocument: JSON? = nil,
                    ids: [String]? = nil,
                    include: [Chroma.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest.Include]? = nil,
                    limit: Int64? = nil,
                    offset: Int64? = nil
                ) async throws(Chroma.Failure) -> Chroma.GetResponse {
                    try await self.contract.tenants.databases.collections.get(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.GetTenantDatabaseCollectionIdRequest(
                            where: `where`,
                            whereDocument: whereDocument,
                            ids: ids,
                            include: include,
                            limit: limit,
                            offset: offset
                        )
                    )
                }
                public func query(
                    _ query: Chroma.API.Tenants.Databases.Collections.Request.QueryQuery,
                    _ request: Chroma.API.Tenants.Databases.Collections.Request.Query
                ) async throws(Chroma.Failure) -> Chroma.QueryResponse {
                    try await self.contract.tenants.databases.collections.query(tenant: self.tenant, database: self.database, collectionId: self.collectionId, query, request)
                }
                public func search(
                    searches: [Chroma.SearchPayload],
                    readLevel: Chroma.API.Tenants.Databases.Collections.Request.Search.ReadLevel? = nil
                ) async throws(Chroma.Failure) -> Chroma.SearchResponse {
                    try await self.contract.tenants.databases.collections.search(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.Search(searches: searches, readLevel: readLevel)
                    )
                }
                public func update(
                    ids: [String],
                    documents: [String?]? = nil,
                    embeddings: Chroma.UpdateEmbeddingsPayload? = nil,
                    metadatas: [[String: Chroma.API.Tenants.Databases.Collections.Request.Update.Metadatas]?]? = nil,
                    uris: [String?]? = nil
                ) async throws(Chroma.Failure) -> JSON {
                    try await self.contract.tenants.databases.collections.update(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.Update(ids: ids, documents: documents, embeddings: embeddings, metadatas: metadatas, uris: uris)
                    )
                }
                public func upsert(
                    embeddings: Chroma.EmbeddingsPayload,
                    ids: [String],
                    documents: [String?]? = nil,
                    metadatas: [[String: Chroma.API.Tenants.Databases.Collections.Request.Upsert.Metadatas]?]? = nil,
                    uris: [String?]? = nil
                ) async throws(Chroma.Failure) -> JSON {
                    try await self.contract.tenants.databases.collections.upsert(
                        tenant: self.tenant,
                        database: self.database,
                        collectionId: self.collectionId,
                        Chroma.API.Tenants.Databases.Collections.Request.Upsert(embeddings: embeddings, ids: ids, documents: documents, metadatas: metadatas, uris: uris)
                    )
                }

                public struct AttachedFunctions: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public func callAsFunction(_ name: String) -> Chroma.Path.Tenant.Database.Collection.AttachedFunctions.Item {
                        .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId, name: name)
                    }

                    public struct Item: Sendable {
                        let contract: Chroma.API
                        let tenant: String
                        let database: String
                        let collectionId: String
                        let name: String
                        public func addInput(inputCollectionId: String) async throws(Chroma.Failure) -> Chroma.AddAttachedFunctionInputResponse {
                            try await self.contract.tenants.databases.collections.attachedFunctions.addInput(
                                tenant: self.tenant,
                                database: self.database,
                                collectionId: self.collectionId,
                                name: self.name,
                                Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request.AddInput(inputCollectionId: inputCollectionId)
                            )
                        }
                        public func detach(deleteOutput: Bool? = nil) async throws(Chroma.Failure) -> Chroma.DetachFunctionResponse {
                            try await self.contract.tenants.databases.collections.attachedFunctions.detach(
                                tenant: self.tenant,
                                database: self.database,
                                collectionId: self.collectionId,
                                name: self.name,
                                Chroma.API.Tenants.Databases.Collections.AttachedFunctions.Request.Detach(deleteOutput: deleteOutput)
                            )
                        }
                    }
                }

                public struct Conditional: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public var commit: Chroma.Path.Tenant.Database.Collection.Conditional.Commit { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }
                    public var get: Chroma.Path.Tenant.Database.Collection.Conditional.Get { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }

                    public struct Commit: Sendable {
                        let contract: Chroma.API
                        let tenant: String
                        let database: String
                        let collectionId: String
                        public func create(
                            operations: [Chroma.ConditionalTransactionOperationPayload],
                            readIds: [String]? = nil,
                            readToken: Int64? = nil
                        ) async throws(Chroma.Failure) -> Chroma.ConditionalCommitResult {
                            try await self.contract.tenants.databases.collections.conditional.commit.create(
                                tenant: self.tenant,
                                database: self.database,
                                collectionId: self.collectionId,
                                Chroma.API.Tenants.Databases.Collections.Conditional.Commit.Request.Create(operations: operations, readIds: readIds, readToken: readToken)
                            )
                        }
                    }

                    public struct Get: Sendable {
                        let contract: Chroma.API
                        let tenant: String
                        let database: String
                        let collectionId: String
                        public func create(
                            where: JSON? = nil,
                            whereDocument: JSON? = nil,
                            ids: [String]? = nil,
                            include: [Chroma.API.Tenants.Databases.Collections.Conditional.Get.Request.Create.Include]? = nil,
                            limit: Int64? = nil,
                            offset: Int64? = nil,
                            readToken: Int64? = nil
                        ) async throws(Chroma.Failure) -> Chroma.ConditionalGetResponse {
                            try await self.contract.tenants.databases.collections.conditional.get.create(
                                tenant: self.tenant,
                                database: self.database,
                                collectionId: self.collectionId,
                                Chroma.API.Tenants.Databases.Collections.Conditional.Get.Request.Create(
                                    where: `where`,
                                    whereDocument: whereDocument,
                                    ids: ids,
                                    include: include,
                                    limit: limit,
                                    offset: offset,
                                    readToken: readToken
                                )
                            )
                        }
                    }
                }

                public struct Count: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public func get(readLevel: Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery.ReadLevel? = nil) async throws(Chroma.Failure) -> Int64 {
                        try await self.contract.tenants.databases.collections.count.get(
                            tenant: self.tenant,
                            database: self.database,
                            collectionId: self.collectionId,
                            Chroma.API.Tenants.Databases.Collections.Count.Request.GetQuery(readLevel: readLevel)
                        )
                    }
                }

                public struct ForkCount: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public func get() async throws(Chroma.Failure) -> Chroma.ForkCountResponse {
                        try await self.contract.tenants.databases.collections.forkCount.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
                    }
                }

                public struct Functions: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public var attach: Chroma.Path.Tenant.Database.Collection.Functions.Attach { .init(contract: contract, tenant: tenant, database: database, collectionId: collectionId) }

                    public struct Attach: Sendable {
                        let contract: Chroma.API
                        let tenant: String
                        let database: String
                        let collectionId: String
                        public func create(functionId: String, name: String, outputCollection: String, params: JSON? = nil) async throws(Chroma.Failure) -> Chroma.AttachFunctionResponse {
                            try await self.contract.tenants.databases.collections.functions.attach.create(
                                tenant: self.tenant,
                                database: self.database,
                                collectionId: self.collectionId,
                                Chroma.API.Tenants.Databases.Collections.Functions.Attach.Request.Create(functionId: functionId, name: name, outputCollection: outputCollection, params: params)
                            )
                        }
                    }
                }

                public struct IndexingStatus: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    public func get() async throws(Chroma.Failure) -> Chroma.IndexStatusResponse {
                        try await self.contract.tenants.databases.collections.indexingStatus.get(tenant: self.tenant, database: self.database, collectionId: self.collectionId)
                    }
                }

                public struct Function: Sendable {
                    let contract: Chroma.API
                    let tenant: String
                    let database: String
                    let collectionId: String
                    let functionName: String
                    public func get() async throws(Chroma.Failure) -> Chroma.GetAttachedFunctionResponse {
                        try await self.contract.tenants.databases.collections.functions.get(
                            tenant: self.tenant,
                            database: self.database,
                            collectionId: self.collectionId,
                            functionName: self.functionName
                        )
                    }
                }
            }
        }
    }
}
