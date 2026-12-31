# chroma-api

An unofficial interface for the Chroma API. Not affiliated with Chroma.

Use this package when a program stores and searches embeddings in Chroma.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

The API description in `Tests/Fixtures/openapi.json` keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE-APACHE`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

## Install

- `.package(url: "https://github.com/rule-interfaces/chroma-api", branch: "main")`
- `.product(name: "Chroma", package: "chroma-api")`
- `.product(name: "Chroma HTTP Client", package: "chroma-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Chroma Test Support", package: "chroma-api")`

## Products

- `Chroma` (library)
- `Chroma HTTP Client` (library)
- `Chroma Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `Chroma.API.Auth.Identity`

- `get()`: `GET /`

### `Chroma.API.Healthcheck`

- `get()`: `GET /`

### `Chroma.API.Heartbeat`

- `get()`: `GET /`

### `Chroma.API.PreFlightChecks`

- `get()`: `GET /`

### `Chroma.API.Reset`

- `create()`: `POST /`

### `Chroma.API.Tenants`

- `create(_:)`: `POST /`
- `get(tenant:)`: `GET /`
- `update(tenant:_:)`: `PATCH /`

### `Chroma.API.Tenants.Databases`

- `list(tenant:_:)`: `GET /`
- `create(tenant:_:)`: `POST /`
- `get(tenant:database:)`: `GET /`
- `delete(tenant:database:)`: `DELETE /`

### `Chroma.API.Tenants.Databases.Batch.Get`

- `create(tenant:_:)`: `POST /`

### `Chroma.API.Tenants.Databases.ById`

- `get(tenant:databaseId:)`: `GET /`

### `Chroma.API.Tenants.Databases.Collections`

- `list(tenant:database:_:)`: `GET /`
- `create(tenant:database:_:)`: `POST /`
- `get(tenant:database:collectionId:)`
- `replace(tenant:database:collectionId:_:)`: `PUT /`
- `delete(tenant:database:collectionId:)`
- `add(tenant:database:collectionId:_:)`: `POST /`
- `delete(tenant:database:collectionId:_:)`
- `fork(tenant:database:collectionId:_:)`: `POST /`
- `get(tenant:database:collectionId:_:)`
- `query(tenant:database:collectionId:_:_:)`: `POST /`
- `search(tenant:database:collectionId:_:)`: `POST /`
- `update(tenant:database:collectionId:_:)`: `POST /`
- `upsert(tenant:database:collectionId:_:)`: `POST /`

### `Chroma.API.Tenants.Databases.Collections.AttachedFunctions`

- `addInput(tenant:database:collectionId:name:_:)`: `POST /`
- `detach(tenant:database:collectionId:name:_:)`: `POST /`

### `Chroma.API.Tenants.Databases.Collections.ById`

- `get(tenant:database:collectionId:)`: `GET /`

### `Chroma.API.Tenants.Databases.Collections.Conditional.Commit`

- `create(tenant:database:collectionId:_:)`: `POST /`

### `Chroma.API.Tenants.Databases.Collections.Conditional.Get`

- `create(tenant:database:collectionId:_:)`: `POST /`

### `Chroma.API.Tenants.Databases.Collections.Count`

- `get(tenant:database:collectionId:_:)`: `GET /`

### `Chroma.API.Tenants.Databases.Collections.ForkCount`

- `get(tenant:database:collectionId:)`: `GET /`

### `Chroma.API.Tenants.Databases.Collections.Functions`

- `get(tenant:database:collectionId:functionName:)`: `GET /`

### `Chroma.API.Tenants.Databases.Collections.Functions.Attach`

- `create(tenant:database:collectionId:_:)`: `POST /`

### `Chroma.API.Tenants.Databases.Collections.IndexingStatus`

- `get(tenant:database:collectionId:)`: `GET /`

### `Chroma.API.Tenants.Databases.CollectionsCount`

- `get(tenant:database:)`: `GET /`

### `Chroma.API.Tenants.DatabasesCount`

- `get(tenant:)`: `GET /`

### `Chroma.API.Version`

- `get()`: `GET /`

## Laws

- `Chroma.API.Laws.reads(_:)`

## Notice

`Tests/Fixtures/openapi.json` is the OpenAPI 3.1 description of Chroma's database API, unchanged, as the server of [chroma-core/chroma](https://github.com/chroma-core/chroma) at commit `de23e66316caa9edbc571427c9d9e617a8abf458` serves it at `/openapi.json` (built and read on 25 December 2026). Chroma is Copyright its authors and licensed under the [Apache License 2.0](https://github.com/chroma-core/chroma/blob/main/LICENSE). `Sources/Chroma/Generated` and `Sources/Chroma Types/Generated` are generated from it. `Tests/Fixtures/profile.json` states one change: the tenant's path parameter has one name, `tenant`.
