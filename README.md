# iso-11664-1

An independent implementation of ISO 11664-1. Not affiliated with, endorsed by or certified by ISO.

Use this package when you need the CIE standard colorimetric observers of ISO/CIE 11664-1.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-11664-1", branch: "main")`
- `.product(name: "ISO 11664-1", package: "iso-11664-1")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 11664-1` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_11664_1

- `ISO.11664.1` (enum)
- `ISO.11664.1.Observer` (struct)
- `ISO.11664.1.Observer.Evaluation` (enum)
