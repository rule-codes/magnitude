import Magnitude_Test_Support
import Tagged
import Testing

enum `Magnitude.Laws Tests` {}

extension `Magnitude.Laws Tests` {
    @Suite
    struct `Every scalar keeps the laws of Magnitude` {}
}

extension `Magnitude.Laws Tests`.`Every scalar keeps the laws of Magnitude` {
    @Test(arguments: [-Double.infinity, .infinity, .nan, -1.5, -0.0, 0, 2.5, .greatestFiniteMagnitude])
    func `finiteness is checked before sign`(value: Double) {
        #expect(Magnitude<Double>.Laws.finiteness(isCheckedBeforeSign: value))
        #expect(Magnitude<Float>.Laws.finiteness(isCheckedBeforeSign: Float(value)))
    }

    @Test(arguments: [Int.min, -1, 0, 1, Int.max])
    func `an integer is refused only for its sign`(value: Int) {
        #expect(Magnitude<Int>.Laws.finiteness(isCheckedBeforeSign: value))
        #expect(Magnitude<Int8>.Laws.finiteness(isCheckedBeforeSign: Int8(truncatingIfNeeded: value)))
        #expect(Magnitude<UInt>.Laws.finiteness(isCheckedBeforeSign: UInt(truncatingIfNeeded: value)))
        #expect(Magnitude<Int128>.Laws.finiteness(isCheckedBeforeSign: Int128(value)))
    }

    @Test
    func `zero is stored as the scalar's zero`() {
        #expect(Magnitude<Double>.Laws.zero(isCanonical: -0.0))
        #expect(Magnitude<Double>.Laws.zero(isCanonical: 0.0))
        #expect(Magnitude<Float>.Laws.zero(isCanonical: -0.0))
        #expect(Magnitude<Int>.Laws.zero(isCanonical: 0))
    }

    @Test(arguments: [(-1, 0), (0, 0), (0, 2), (2, 0), (3, 3), (1, 255)])
    func `equality, ordering and hashing are those of the stored value`(lhs: Int, rhs: Int) {
        #expect(Magnitude<Double>.Laws.comparison(followsStoredValue: Double(lhs) / 2, Double(rhs) / 2))
        #expect(Magnitude<Double>.Laws.comparison(followsStoredValue: -0.0, Double(rhs)))
        #expect(Magnitude<Int>.Laws.comparison(followsStoredValue: lhs, rhs))
        #expect(Magnitude<Double>.Laws.hashing(followsStoredValue: Double(lhs) / 2))
        #expect(Magnitude<Double>.Laws.hashing(followsStoredValue: -0.0))
        #expect(Magnitude<UInt8>.Laws.hashing(followsStoredValue: UInt8(rhs)))
    }

    @Test(arguments: [0, 2.5, .greatestFiniteMagnitude])
    func `a magnitude is its own magnitude, also when tagged`(value: Double) throws {
        let magnitude = try Magnitude(validating: value)
        #expect(Magnitude<Double>.Laws.magnitude(isIdempotentOn: magnitude))
        #expect(Magnitude<Double>.Laws.magnitude(isIdempotentOn: Tagged<Distance, _>(_unchecked: magnitude)))
    }
}

private enum Distance {}
