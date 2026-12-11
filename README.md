# magnitude

Use this package when a value must be a finite, nonnegative amount of some scalar, such as a length, a duration or a count, and you want that checked once at the boundary instead of at every use.

Class: atom.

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
- `Representable` (typealias)
- `Scalar` (typealias)
- `Tagged.Magnitude` (typealias)

## Laws

- `Magnitude.Laws.comparison(followsStoredValue:_:)`
- `Magnitude.Laws.finiteness(isCheckedBeforeSign:)`
- `Magnitude.Laws.hashing(followsStoredValue:)`
- `Magnitude.Laws.zero(isCanonical:)`
