extension Magnitude {

    @frozen public enum Error: Swift::Error, Hashable {
        case negative
        case nonfinite
    }
}
