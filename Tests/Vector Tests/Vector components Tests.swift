import Testing
import Vector

enum `Vector components Tests` {}

extension `Vector components Tests` {
    @Suite struct `Components and hashing` {

        @Test func `the named components of short vectors write their own slot`() {
            var line = Vector<1, Int>(x: 1)
            line.x = 2
            #expect(line == Vector<1, Int>([2]))

            var plane = Vector<2, Int>(x: 1, y: 1)
            plane.x = 2
            plane.y = 3
            #expect(plane == Vector<2, Int>([2, 3]))
        }

        @Test func `vectors that differ in one component, whichever it is, are not equal`() {
            let vector = Vector<3, Int>(x: 1, y: 2, z: 3)
            #expect(vector != Vector(x: 0, y: 2, z: 3))
            #expect(vector != Vector(x: 1, y: 0, z: 3))
            #expect(vector != Vector(x: 1, y: 2, z: 0))
        }

        @Test func `equal vectors and equal unit vectors collapse in a set`() {
            let vectors: Set = [Vector<2, Double>(x: 1, y: 2), Vector<2, Double>(x: 1, y: 2), Vector<2, Double>(x: 2, y: 1)]
            #expect(vectors.count == 2)
            let units: Set = [Vector<3, Double>.Unit.x, Vector<3, Double>.Unit.x, Vector<3, Double>.Unit.y]
            #expect(units.count == 2)
        }
    }
}
