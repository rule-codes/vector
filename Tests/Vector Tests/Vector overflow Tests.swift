import Testing
import Vector

@Suite struct `Vector overflow Tests` {
    @Test func `The largest and smallest results are exact`() {
        #expect(Vector<1, Int8>(x: 126) + Vector(x: 1) == Vector(x: 127))
        #expect(Vector<1, Int8>(x: -127) - Vector(x: 1) == Vector(x: -128))
        #expect(-Vector<1, Int8>(x: -127) == Vector(x: 127))
        #expect(Vector<1, Int8>(x: -64).scaled(by: 2) == Vector(x: -128))
        #expect(Vector<2, Int8>(x: 9, y: 7).dot(Vector(x: 7, y: 9)) == 126)
        #expect(Vector<3, Int8>(x: 0, y: 8, z: 0).cross(Vector(x: 0, y: 0, z: -16)) == Vector(x: -128, y: 0, z: 0))
    }

    @Test func `Unsigned components reach theirs too`() {
        #expect(Vector<1, UInt8>(x: 254) + Vector(x: 1) == Vector(x: 255))
        #expect(Vector<1, UInt8>(x: 1) - Vector(x: 1) == Vector(x: 0))
    }

    #if os(macOS) || os(Linux) || os(Windows)
        @Test(.timeLimit(.minutes(1)))
        func `A sum and a difference stop`() async {
            await #expect(processExitsWith: .failure) { #expect(Vector<1, Int8>(x: 127) + Vector(x: 1) == .zero) }
            await #expect(processExitsWith: .failure) { #expect(Vector<1, Int8>(x: -128) - Vector(x: 1) == .zero) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `A negation and a multiple stop`() async {
            await #expect(processExitsWith: .failure) { #expect(-Vector<1, Int8>(x: -128) == .zero) }
            await #expect(processExitsWith: .failure) { #expect(Vector<1, Int8>(x: 64).scaled(by: 2) == .zero) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `A dot product stops at a product and at a sum`() async {
            await #expect(processExitsWith: .failure) { #expect(Vector<1, Int8>(x: 64).dot(Vector(x: 2)) == .zero) }
            await #expect(processExitsWith: .failure) { #expect(Vector<2, Int8>(x: 64, y: 64).dot(Vector(x: 1, y: 1)) == .zero) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `A cross product stops at a difference`() async {
            await #expect(processExitsWith: .failure) {
                #expect(Vector<3, Int8>(x: 0, y: 8, z: 8).cross(Vector(x: 0, y: -8, z: 8)) == .zero)
            }
        }
    #endif
}
