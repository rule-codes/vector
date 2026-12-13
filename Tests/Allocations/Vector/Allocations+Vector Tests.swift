#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ordinal
    import Scale
    import Shear
    import Testing
    import Vector

    extension Allocations {
        static let vector = Vector<3, Double>(x: 1, y: 2, z: 3)
        static let other = Vector<3, Double>(x: 4, y: -5, z: 6)

        @Test
        func `Vector sum by hand`() {
            Self.record("Vector.+(_:_:)", expected: 0) { Benchmark.consume(Self.vector + Self.other) }
        }

        @Test
        func `Vector difference by hand`() {
            Self.record("Vector.-(_:_:)", expected: 0) { Benchmark.consume(Self.vector - Self.other) }
        }

        @Test
        func `Vector equality by hand`() {
            Self.record("Vector.==(_:_:)", expected: 0) { Benchmark.consume(Self.vector == Self.other) }
        }

        @Test
        func `Vector dot by hand`() {
            Self.record("Vector.dot(_:)", expected: 0) { Benchmark.consume(Self.vector.dot(Self.other)) }
        }

        @Test
        func `Vector hash by hand`() {
            Self.record("Vector.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.vector.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Vector init by hand`() {
            Self.record("Vector.init(_:)", expected: 0) { Benchmark.consume(Vector<3, Double>([1, 2, 3])) }
        }

        @Test
        func `Vector init repeating by hand`() {
            Self.record("Vector.init(repeating:)", expected: 0) { Benchmark.consume(Vector<3, Double>(repeating: 2)) }
        }

        @Test
        func `Vector interpolated by hand`() {
            Self.record("Vector.interpolated(to:at:)", expected: 0) {
                Benchmark.consume(Self.vector.interpolated(to: Self.other, at: 0.25))
            }
        }

        @Test
        func `Vector length by hand`() {
            Self.record("Vector.length", expected: 0) { Benchmark.consume(Self.vector.length) }
        }

        @Test
        func `Vector normalized by hand`() {
            Self.record("Vector.normalized", expected: 0) {
                do throws(Vector<3, Double>.Error) { Benchmark.consume(try Self.vector.normalized) } catch {}
            }
        }

        @Test
        func `Vector unit by hand`() {
            Self.record("Vector.unit", expected: 0) {
                do throws(Vector<3, Double>.Error) { Benchmark.consume(try Self.vector.unit) } catch {}
            }
        }

        @Test
        func `Vector map by hand`() {
            Self.record("Vector.map(_:)", expected: 0) { Benchmark.consume(Self.vector.map { $0 * 2 }) }
        }

        @Test
        func `Vector scaled by hand`() {
            Self.record("Vector.scaled(by:)", expected: 0) { Benchmark.consume(Self.vector.scaled(by: 3)) }
        }

        @Test
        func `Vector subscript by hand`() {
            Self.record("Vector.subscript(_:)", expected: 0) {
                var vector = Self.vector
                vector[1 as Ordinal] = 5
                Benchmark.consume(vector[2 as Ordinal])
            }
        }

        @Test
        func `Vector zero by hand`() {
            Self.record("Vector.zero", expected: 0) { Benchmark.consume(Vector<3, Double>.zero) }
        }

        @Test
        func `Vector iterator by hand`() {
            Self.record("Vector.makeIterator()", expected: 0) {
                var iterator = Self.vector.makeIterator()
                Benchmark.consume(iterator.next())
            }
            Self.record("Vector.Iterator.next()", expected: 0) {
                var iterator = Self.vector.makeIterator()
                var sum = 0.0
                while let value = iterator.next() { sum += value }
                Benchmark.consume(sum)
            }
        }

        @Test
        func `Vector reversed by hand`() {
            Self.record("Vector.reversed()", expected: 0) { Benchmark.consume(Self.vector.reversed()) }
            Self.record("Vector.Reversed.makeIterator()", expected: 0) {
                var iterator = Self.vector.reversed().makeIterator()
                Benchmark.consume(iterator.next())
            }
        }

        @Test
        func `Shear applied by hand`() throws(Shear<3, Double>.Error) {
            let shear = try Shear<3, Double>(target: .primary, source: .secondary, factor: Scale(0.5))
            Self.record("Shear.applied(to:)", expected: 0) {
                do throws(Vector<3, Double>.Error) { Benchmark.consume(try shear.applied(to: Self.vector)) } catch {}
            }
        }
    }
#endif
