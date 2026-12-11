extension Magnitude {

    @frozen public enum Error: Swift::Error, Hashable, Sendable {
        case negative
        case nonfinite
    }
}
