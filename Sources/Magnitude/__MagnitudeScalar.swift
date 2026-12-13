public protocol __MagnitudeScalar: Comparable {
    static var zero: Self { get }
    var isFinite: Bool { get }
}

extension __MagnitudeScalar where Self: BinaryInteger {
    @inlinable public var isFinite: Bool { true }
}
