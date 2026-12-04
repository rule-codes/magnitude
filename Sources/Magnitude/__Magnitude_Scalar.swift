public protocol __Magnitude_Scalar: Comparable {
    static var zero: Self { get }
    var isFinite: Bool { get }
}

extension __Magnitude_Scalar where Self: BinaryInteger {
    @inlinable public var isFinite: Bool { true }
}
