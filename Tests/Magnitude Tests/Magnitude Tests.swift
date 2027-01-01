import Foundation
import Magnitude
import Standard_Library_Extensions_Test_Support
import Tagged
import Testing

private enum InnerDomain {}
private enum OuterDomain {}

private func requireExactType<T>(_ value: T, _: T.Type) {}

@Test
func `integer validation accepts zero and positive boundaries`() throws {
    #expect(try Magnitude<Int>(validating: 0) == .zero)
    #expect(try Magnitude<Int>(validating: Int.max).value == Int.max)
    #expect(try Magnitude<UInt>(validating: UInt.max).value == UInt.max)
}

@Test
func `integer validation rejects negative values`() {
    #expect(throws: Magnitude<Int>.Error.negative) {
        try Magnitude<Int>(validating: -1)
    }
}

@Test
func `floating point validation rejects nonfinite and negative values`() {
    #expect(throws: Magnitude<Double>.Error.nonfinite) {
        try Magnitude<Double>(validating: .nan)
    }
    #expect(throws: Magnitude<Double>.Error.nonfinite) {
        try Magnitude<Double>(validating: .infinity)
    }
    #expect(throws: Magnitude<Double>.Error.nonfinite) {
        try Magnitude<Double>(validating: -.infinity)
    }
    #expect(throws: Magnitude<Double>.Error.negative) {
        try Magnitude<Double>(validating: -0.5)
    }
}

@Test
func `negative floating point zero canonicalizes to positive zero`() throws {
    let value = try Magnitude<Double>(validating: -0.0)
    #expect(value == .zero)
    #expect(value.value.sign == .plus)
}

@Test
func `Codable round trip validates decoded values`() throws {
    let source = try Magnitude<Double>(validating: 3.5)
    let encoded = try JSONEncoder().encode(source)
    let decoded = try JSONDecoder().decode(Magnitude<Double>.self, from: encoded)
    #expect(decoded == source)
    #expect(throws: DecodingError.self) {
        try JSONDecoder().decode(Magnitude<Double>.self, from: Data("-1".utf8))
    }
    let data = try PropertyListEncoder().encode([Double.infinity])
    #expect(throws: DecodingError.self) {
        try PropertyListDecoder().decode([Magnitude<Double>].self, from: data)
    }
}

@Test
func `tagged projection retains its domain and value role`() throws {
    let value = try Magnitude<Int>(validating: 7)
    let source = Tagged<InnerDomain, Magnitude<Int>>(_unchecked: value)
    let projected = source.magnitude
    requireExactType(projected, Tagged<InnerDomain, Magnitude<Int>>.self)
    #expect(projected == Tagged<InnerDomain, Magnitude<Int>>(_unchecked: value))
}

@Test
func `nested tagged projection retains every domain layer`() throws {
    let value = try Magnitude<Int>(validating: 11)
    let inner = Tagged<InnerDomain, Magnitude<Int>>(_unchecked: value)
    let source = Tagged<OuterDomain, Tagged<InnerDomain, Magnitude<Int>>>(
        _unchecked: inner
    )
    let projected = source.magnitude
    requireExactType(
        projected,
        Tagged<OuterDomain, Tagged<InnerDomain, Magnitude<Int>>>.self
    )
    #expect(
        projected
            == Tagged<OuterDomain, Tagged<InnerDomain, Magnitude<Int>>>(
                _unchecked: inner
            )
    )
}

private struct EncodingScalar: Magnitude.Scalar, Encodable {
    let value: Int
}

extension EncodingScalar {
    static var zero: Self { Self(value: 0) }
    var isFinite: Bool { true }
    static func < (lhs: Self, rhs: Self) -> Bool { lhs.value < rhs.value }
}

private struct DecodingScalar: Magnitude.Scalar, Decodable {
    let value: Int
}

extension DecodingScalar {
    static var zero: Self { Self(value: 0) }
    var isFinite: Bool { true }
    static func < (lhs: Self, rhs: Self) -> Bool { lhs.value < rhs.value }
}

@Test func `Encoding and decoding support independent scalar conformances`() throws {
    let source = try Magnitude(validating: EncodingScalar(value: 7))
    let data = try JSONEncoder().encode(source)
    let decoded = try JSONDecoder().decode(Magnitude<DecodingScalar>.self, from: data)
    #expect(decoded.value.value == 7)
}

@Test func `Decode only scalar storage still validates the magnitude invariant`() {
    let data = Data(#"{"value":-1}"#.utf8)
    #expect(throws: DecodingError.self) {
        try JSONDecoder().decode(Magnitude<DecodingScalar>.self, from: data)
    }
}

@Test func `An integer scalar is finite unless it says otherwise`() {
    func finite<Storage: Magnitude.Scalar>(_ value: Storage) -> Bool { value.isFinite }
    #expect(finite(Int.min) && finite(Int.max))
    #expect(finite(Int8.min) && finite(UInt64.max))
    #expect(finite(Int128.min) && finite(UInt128.max))
}

@Test func `Encoding writes the bare stored value, with no wrapper`() throws {
    let double = try JSONEncoder().encode(try Magnitude<Double>(validating: 3.5))
    let integer = try JSONEncoder().encode(try Magnitude<Int>(validating: 7))
    #expect(String(decoding: double, as: UTF8.self) == "3.5")
    #expect(String(decoding: integer, as: UTF8.self) == "7")
}

@Test func `A magnitude's magnitude is the value itself`() throws {
    let value = try Magnitude<Int>(validating: 7)
    requireExactType(value.magnitude, Magnitude<Int>.self)
    #expect(value.magnitude == value)
}

@Test
func `integer literal is a magnitude without try`() {
    let count: Magnitude<Int> = 7
    #expect(count.value == 7)
    let zero: Magnitude<UInt8> = 0
    #expect(zero == .zero)
}

@Test
func `float literal is a magnitude without try`() {
    let radius: Magnitude<Double> = 3.5
    #expect(radius.value == 3.5)
    let width: Magnitude<Float> = 0.25
    #expect(width.value == 0.25)
}

@Test
func `integer literal fills a floating point magnitude`() {
    let radius: Magnitude<Double> = 3
    #expect(radius.value == 3)
}

@Test(.hang)
func `negative literal is refused by the check`() async {
    #expect(throws: Magnitude<Int>.Error.negative) {
        try Magnitude<Int>(validating: -1)
    }
    #expect(throws: Magnitude<Double>.Error.negative) {
        try Magnitude<Double>(validating: -3.5)
    }
    #if os(macOS) || os(Linux) || os(Windows)
        await #expect(processExitsWith: .failure) {
            let _: Magnitude<Int> = -1
        }
        await #expect(processExitsWith: .failure) {
            let _: Magnitude<Double> = -3.5
        }
    #endif
}

@Test
func `a literal at the edge of the finite nonnegative values is a magnitude`() {
    #expect(Magnitude<Double>(floatLiteral: .greatestFiniteMagnitude).value == .greatestFiniteMagnitude)
    #expect(Magnitude<Double>(floatLiteral: -0.0).value.sign == .plus)
    #expect(Magnitude<Int>(integerLiteral: .max).value == .max)
}

#if os(macOS) || os(Linux) || os(Windows)
    @Test(.hang)
    func `a literal just past the finite nonnegative values stops the program`() async {
        await #expect(processExitsWith: .failure) {
            _ = Magnitude<Double>(floatLiteral: -.leastNonzeroMagnitude)
        }
        await #expect(processExitsWith: .failure) {
            _ = Magnitude<Double>(floatLiteral: .infinity)
        }
        await #expect(processExitsWith: .failure) {
            _ = Magnitude<Int>(integerLiteral: -1)
        }
    }
#endif
