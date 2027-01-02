# magnitude

Use this package when a value must be a finite, nonnegative amount of some scalar, such as a length, a duration or a count, and you want that checked once at the boundary instead of at every use.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/magnitude", branch: "main")`
- `.product(name: "Magnitude", package: "magnitude")`
- `.product(name: "Magnitude Test Support", package: "magnitude")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Magnitude` (library)
- `Magnitude Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Magnitude

- `Magnitude` (struct)
- `Magnitude.Error` (enum)
- `Magnitude.Representable` (typealias)
- `Magnitude.Scalar` (typealias)
- `Tagged.Magnitude` (typealias)

### Magnitude_Test_Support

- `Magnitude.Laws` (enum)

## Laws

- `Magnitude.Laws.comparison(followsStoredValue:_:)`
- `Magnitude.Laws.finiteness(isCheckedBeforeSign:)`
- `Magnitude.Laws.hashing(followsStoredValue:)`
- `Magnitude.Laws.magnitude(isIdempotentOn:)`
- `Magnitude.Laws.zero(isCanonical:)`
