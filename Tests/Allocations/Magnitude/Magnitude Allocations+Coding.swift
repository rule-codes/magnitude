#if (os(macOS) || os(Linux)) && !DEBUG
    extension Allocations {
        struct Sink: Encoder, SingleValueEncodingContainer {
            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy _: Key.Type) -> KeyedEncodingContainer<Key> {
                fatalError("the count encodes a single value only")
            }

            func unkeyedContainer() -> any UnkeyedEncodingContainer {
                fatalError("the count encodes a single value only")
            }

            func singleValueContainer() -> any SingleValueEncodingContainer { self }

            mutating func encodeNil() {}
            mutating func encode(_: Swift.Bool) {}
            mutating func encode(_: Swift.String) {}
            mutating func encode(_: Swift.Double) {}
            mutating func encode(_: Swift.Float) {}
            mutating func encode(_: Swift.Int) {}
            mutating func encode(_: Swift.Int8) {}
            mutating func encode(_: Swift.Int16) {}
            mutating func encode(_: Swift.Int32) {}
            mutating func encode(_: Swift.Int64) {}
            mutating func encode(_: Swift.UInt) {}
            mutating func encode(_: Swift.UInt8) {}
            mutating func encode(_: Swift.UInt16) {}
            mutating func encode(_: Swift.UInt32) {}
            mutating func encode(_: Swift.UInt64) {}
            mutating func encode<T: Encodable>(_: T) {}
        }

        struct Source: Decoder, SingleValueDecodingContainer {
            enum Refusal: Swift.Error { case unsupported }

            let value: Swift.Int

            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy _: Key.Type) throws(Refusal) -> KeyedDecodingContainer<Key> {
                throw .unsupported
            }

            func unkeyedContainer() throws(Refusal) -> any UnkeyedDecodingContainer { throw .unsupported }

            func singleValueContainer() -> any SingleValueDecodingContainer { self }

            func decodeNil() -> Swift.Bool { false }
            func decode(_: Swift.Bool.Type) -> Swift.Bool { value != 0 }
            func decode(_: Swift.String.Type) throws(Refusal) -> Swift.String { throw .unsupported }
            func decode(_: Swift.Double.Type) -> Swift.Double { Swift.Double(value) }
            func decode(_: Swift.Float.Type) -> Swift.Float { Swift.Float(value) }
            func decode(_: Swift.Int.Type) -> Swift.Int { value }
            func decode(_: Swift.Int8.Type) -> Swift.Int8 { Swift.Int8(truncatingIfNeeded: value) }
            func decode(_: Swift.Int16.Type) -> Swift.Int16 { Swift.Int16(truncatingIfNeeded: value) }
            func decode(_: Swift.Int32.Type) -> Swift.Int32 { Swift.Int32(truncatingIfNeeded: value) }
            func decode(_: Swift.Int64.Type) -> Swift.Int64 { Swift.Int64(value) }
            func decode(_: Swift.UInt.Type) -> Swift.UInt { Swift.UInt(bitPattern: value) }
            func decode(_: Swift.UInt8.Type) -> Swift.UInt8 { Swift.UInt8(truncatingIfNeeded: value) }
            func decode(_: Swift.UInt16.Type) -> Swift.UInt16 { Swift.UInt16(truncatingIfNeeded: value) }
            func decode(_: Swift.UInt32.Type) -> Swift.UInt32 { Swift.UInt32(truncatingIfNeeded: value) }
            func decode(_: Swift.UInt64.Type) -> Swift.UInt64 { Swift.UInt64(bitPattern: Swift.Int64(value)) }
            func decode<T: Decodable>(_: T.Type) throws -> T { try T(from: self) }
        }
    }
#endif
