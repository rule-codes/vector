#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vector

    extension Allocations {
        typealias Unit = Vector<3, Double>.Unit

        static let tilted = Unit(_unchecked: Vector(x: 0.6, y: 0.8, z: 0))

        @Test
        func `Vector Unit equality by hand`() {
            Self.record("Vector.Unit.==(_:_:)", expected: 0) { Benchmark.consume(Self.tilted == Unit.x) }
        }

        @Test
        func `Vector Unit dot by hand`() {
            Self.record("Vector.Unit.dot(_:)", expected: 0) { Benchmark.consume(Self.tilted.dot(Unit.y)) }
        }

        @Test
        func `Vector Unit hash by hand`() {
            Self.record("Vector.Unit.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.tilted.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Vector Unit init by hand`() {
            Self.record("Vector.Unit.init(_:)", expected: 0) {
                do throws(Vector<3, Double>.Error) { Benchmark.consume(try Unit(Vector(x: 3, y: 4, z: 0))) } catch {}
            }
        }

        @Test
        func `Vector Unit init unchecked by hand`() {
            Self.record("Vector.Unit.init(_unchecked:)", expected: 0) {
                Benchmark.consume(Unit(_unchecked: Vector(x: 0, y: 0, z: 1)))
            }
        }

        @Test
        func `Vector Unit negated by hand`() {
            Self.record("Vector.Unit.negated", expected: 0) { Benchmark.consume(Self.tilted.negated) }
        }

        @Test
        func `Vector Unit cross by hand`() {
            Self.record("Vector.Unit.cross(_:)", expected: 0) { Benchmark.consume(Self.tilted.cross(Unit.z)) }
        }

        @Test
        func `Vector Unit normal by hand`() {
            Self.record("Vector.Unit.normal(with:)", expected: 0) {
                Benchmark.consume(Self.tilted.normal(with: Unit.z))
            }
        }

        @Test
        func `Vector Unit axes by hand`() {
            Self.record("Vector.Unit.x", expected: 0) { Benchmark.consume(Unit.x) }
            Self.record("Vector.Unit.y", expected: 0) { Benchmark.consume(Unit.y) }
            Self.record("Vector.Unit.z", expected: 0) { Benchmark.consume(Unit.z) }
        }
    }
#endif
