#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Magnitude
    import Testing

    extension Allocations {
        enum Label {}

        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let length = Tagged<Label, Magnitude<Swift.Double>>(_unchecked: .zero)
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let size = Magnitude<Swift.Double>.zero

        @Test
        func `Tagged.magnitude`() {
            Self.record("Tagged.magnitude", expected: 0) { Benchmark.consume(Self.length.magnitude) }
        }

        @Test
        func `Magnitude.encode(to:)`() {
            Self.record("Magnitude.encode(to:)", expected: 0) { do { try Self.size.encode(to: Sink()) } catch {} }
        }

        @Test
        func `Magnitude.init(from:)`() {
            Self.record("Magnitude.init(from:)", expected: 0) {
                do { Benchmark.consume(try Magnitude<Swift.Double>(from: Source(value: 7))) } catch {}
            }
        }
    }
#endif
