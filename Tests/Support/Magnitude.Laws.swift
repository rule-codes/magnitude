public import Magnitude

extension Magnitude {

    public enum Laws {}
}

extension Magnitude.Laws {

    @inlinable
    public static func finiteness(isCheckedBeforeSign value: Storage) -> Bool {
        do throws(Magnitude.Error) {
            let magnitude = try Magnitude(validating: value)
            return value.isFinite && value >= .zero && magnitude.value == value
        } catch {
            if !value.isFinite { return error == .nonfinite }
            return value < .zero && error == .negative
        }
    }

    @inlinable
    public static func zero(isCanonical value: Storage) -> Bool {
        guard value == .zero else { return true }
        guard let magnitude = validated(value) else { return false }
        return magnitude == .zero && "\(magnitude.value)" == "\(Storage.zero)"
    }

    @inlinable
    public static func comparison(followsStoredValue lhs: Storage, _ rhs: Storage) -> Bool {
        guard let left = validated(lhs), let right = validated(rhs) else {
            return true
        }
        return (left == right) == (lhs == rhs) && (left < right) == (lhs < rhs)
    }
}

extension Magnitude.Laws {

    @inlinable
    public static func magnitude<Value: Magnitude<Storage>.Representable>(isIdempotentOn value: Value) -> Bool
    where
        Value.Magnitude: Magnitude<Storage>.Representable & Equatable,
        Value.Magnitude.Magnitude == Value.Magnitude
    {
        value.magnitude.magnitude == value.magnitude
    }
}

extension Magnitude.Laws {

    @usableFromInline
    static func validated(_ value: Storage) -> Magnitude? {
        do throws(Magnitude.Error) {
            return try Magnitude(validating: value)
        } catch {
            return nil
        }
    }
}

extension Magnitude.Laws where Storage: Hashable {

    @inlinable
    public static func hashing(followsStoredValue value: Storage) -> Bool {
        guard let magnitude = validated(value) else { return true }
        return magnitude.hashValue == value.hashValue
    }
}
