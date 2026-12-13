#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Testing
    import Vector

    extension Allocations {
        static let encodedVector = Data("[1,2,3]".utf8)

        @Test
        func `Vector encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Vector.encode(to:)", expected: 11) {
                do { Benchmark.consume(try encoder.encode(Vector<3, Double>(x: 1, y: 2, z: 3))) } catch {}
            }
        }

        @Test
        func `Vector decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Vector.init(from:)", expected: 16) {
                do { Benchmark.consume(try decoder.decode(Vector<3, Double>.self, from: Self.encodedVector)) } catch {}
            }
        }
    }
#endif
