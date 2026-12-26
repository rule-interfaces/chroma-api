#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chroma
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ChromaContracts.API.Auth.Identity.Get.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Auth.Identity.Get.route) }
            Self.record("ChromaContracts.API.Healthcheck.Get.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Healthcheck.Get.route) }
            Self.record("ChromaContracts.API.Heartbeat.Get.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Heartbeat.Get.route) }
            Self.record("ChromaContracts.API.PreFlightChecks.Get.route", expected: 3) { Benchmark.consume(ChromaContracts.API.PreFlightChecks.Get.route) }
            Self.record("ChromaContracts.API.Reset.Create.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Reset.Create.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Batch.Get.Create.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Batch.Get.Create.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.ById.Get.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.ById.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.ById.Get.route", expected: 4) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.ById.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.AddInput.route", expected: 6) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.AddInput.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Detach.route", expected: 6) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.AttachedFunctions.Detach.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Create.route", expected: 5) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Conditional.Commit.Create.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Create.route", expected: 5) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Conditional.Get.Create.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Count.Get.route", expected: 6) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Count.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.ForkCount.Get.route", expected: 6) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.ForkCount.Get.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Functions.Attach.Create.route", expected: 5) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Functions.Attach.Create.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Functions.Get.route", expected: 5) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Functions.Get.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.IndexingStatus.Get.route", expected: 6) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.IndexingStatus.Get.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.List.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.List.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Create.route", expected: 4) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Create.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.GetTenantDatabaseCollectionId.route", expected: 4) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.GetTenantDatabaseCollectionId.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Replace.route", expected: 4) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Replace.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.DeleteTenantDatabaseCollectionId.route", expected: 4) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.DeleteTenantDatabaseCollectionId.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Add.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Add.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.DeleteTenantDatabaseCollectionIdRequest.route", expected: 5) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.DeleteTenantDatabaseCollectionIdRequest.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Fork.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Fork.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.GetTenantDatabaseCollectionIdRequest.route", expected: 5) {
                Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.GetTenantDatabaseCollectionIdRequest.route)
            }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Query.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Query.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Search.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Search.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Update.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Update.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Collections.Upsert.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Collections.Upsert.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.CollectionsCount.Get.route", expected: 5) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.CollectionsCount.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.List.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.List.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Create.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Create.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Get.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Databases.Delete.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.Databases.Delete.route) }
            Self.record("ChromaContracts.API.Tenants.DatabasesCount.Get.route", expected: 3) { Benchmark.consume(ChromaContracts.API.Tenants.DatabasesCount.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Create.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Tenants.Create.route) }
            Self.record("ChromaContracts.API.Tenants.Get.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Tenants.Get.route) }
            Self.record("ChromaContracts.API.Tenants.Update.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Tenants.Update.route) }
            Self.record("ChromaContracts.API.Version.Get.route", expected: 2) { Benchmark.consume(ChromaContracts.API.Version.Get.route) }
        }
    }
#endif
