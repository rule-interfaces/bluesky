# bluesky

Bluesky's API as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bluesky", branch: "main")`
- `.product(name: "Bluesky", package: "bluesky")`
- `.product(name: "Bluesky HTTP Client", package: "bluesky")`
- `.product(name: "Bluesky Test Support", package: "bluesky")`

## Products

- `Bluesky` (library)
- `Bluesky HTTP Client` (library)
- `Bluesky Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Bluesky

- `Bluesky` (enum)
- `Bluesky.API` (struct)
- `Bluesky.API.Interface` (protocol)
- `Bluesky.App` (enum)
- `Bluesky.App.Embed` (enum)
- `Bluesky.App.Embed.Aspect` (struct)
- `Bluesky.App.Embed.Video` (struct)
- `Bluesky.App.Feed` (enum)
- `Bluesky.App.Feed.Post` (struct)
- `Bluesky.App.Richtext` (enum)
- `Bluesky.App.Richtext.Facet` (struct)
- `Bluesky.App.Richtext.Facet.Feature` (enum)
- `Bluesky.App.Richtext.Facet.Feature.Coder` (struct)
- `Bluesky.App.Richtext.Facet.Feature.Coder.Buffer` (typealias)
- `Bluesky.App.Richtext.Facet.Feature.Coder.Failure` (typealias)
- `Bluesky.App.Richtext.Facet.Feature.Coder.Input` (typealias)
- `Bluesky.App.Richtext.Facet.Feature.Coder.Output` (typealias)
- `Bluesky.App.Richtext.Facet.Index` (struct)
- `Bluesky.App.Video` (enum)
- `Bluesky.App.Video.API` (struct)
- `Bluesky.App.Video.API.Interface` (protocol)
- `Bluesky.App.Video.Job` (struct)
- `Bluesky.App.Video.Job.Lookup` (struct)
- `Bluesky.App.Video.Job.State` (struct)
- `Bluesky.App.Video.Job.Status` (struct)
- `Bluesky.App.Video.Limits` (struct)
- `Bluesky.App.Video.Parts` (struct)
- `Bluesky.App.Video.Parts.End` (struct)
- `Bluesky.App.Video.Parts.Part` (struct)
- `Bluesky.App.Video.Parts.Start` (struct)
- `Bluesky.App.Video.Upload` (struct)
- `Bluesky.Atproto` (enum)
- `Bluesky.Atproto.CID` (struct)
- `Bluesky.Atproto.DID` (struct)
- `Bluesky.Atproto.Repo` (enum)
- `Bluesky.Atproto.Repo.API` (struct)
- `Bluesky.Atproto.Repo.API.Interface` (protocol)
- `Bluesky.Atproto.Repo.Blob` (struct)
- `Bluesky.Atproto.Repo.Blob.Link` (struct)
- `Bluesky.Atproto.Repo.Record` (struct)
- `Bluesky.Atproto.Repo.Record.Creation` (struct)
- `Bluesky.Atproto.Repo.Record.Lookup` (struct)
- `Bluesky.Atproto.Server` (enum)
- `Bluesky.Atproto.Server.API` (struct)
- `Bluesky.Atproto.Server.API.Interface` (protocol)
- `Bluesky.Atproto.Server.Session` (struct)
- `Bluesky.Atproto.Server.Session.Creation` (struct)
- `Bluesky.Atproto.Server.Session.Document` (struct)
- `Bluesky.Atproto.Server.Session.Document.Coder` (struct)
- `Bluesky.Atproto.Server.Session.Document.Coder.Buffer` (typealias)
- `Bluesky.Atproto.Server.Session.Document.Coder.Failure` (typealias)
- `Bluesky.Atproto.Server.Session.Document.Coder.Input` (typealias)
- `Bluesky.Atproto.Server.Session.Document.Coder.Output` (typealias)
- `Bluesky.Atproto.Server.Token` (struct)
- `Bluesky.Atproto.Server.Token.Request` (struct)
- `Bluesky.Atproto.TID` (struct)
- `Bluesky.Atproto.URI` (struct)
- `Bluesky.Error` (struct)
- `Bluesky.Failure` (enum)
- `Bluesky.Failure.Refusal` (struct)
- `Bluesky.Failure.Refusal.Body` (typealias)
- `Bluesky.Failure.Refusal.Buffer` (typealias)
- `Bluesky.Failure.Refusal.Failure` (typealias)
- `Bluesky.Failure.Refusal.Input` (typealias)
- `Bluesky.Failure.Refusal.Output` (typealias)

### Bluesky_Test_Support

- `Bluesky.API.Laws` (enum)

## Operations

### `Bluesky.App.Video.API`

- `limits()`: `GET /`
- `upload(_:_:)`: `POST /`
- `start(_:)`: `POST /`
- `send(_:_:)`: `POST /`
- `finish(_:)`: `POST /`
- `abort(_:)`: `POST /`
- `job(_:)`: `GET /`

### `Bluesky.Atproto.Repo.API`

- `create(_:)`: `POST /`
- `find(_:)`: `GET /`

### `Bluesky.Atproto.Server.API`

- `session(_:)`: `POST /`
- `token(_:)`: `GET /`

## Laws

- `Bluesky.API.Laws.answers(_:_:at:as:)`
- `Bluesky.API.Laws.reads(_:)`
