public protocol __MagnitudeRepresentable {
    associatedtype Magnitude
    var magnitude: Magnitude { get }
}

@available(*, deprecated, renamed: "Magnitude.Representable")
public typealias Representable = __MagnitudeRepresentable
