import Testing
import Vector

enum `Vector unit Tests` {}

extension `Vector unit Tests` {
    @Suite struct `A unit vector has length one` {
        typealias Unit = Vector<3, Double>.Unit

        @Test func `A unit of a vector is its normalised direction`() throws {
            let value = Vector<3, Double>(x: 2, y: 3, z: 6)
            #expect(try value.unit.vector == value.normalized)
            #expect(try Unit(value) == value.unit)
        }

        @Test func `A unit of a unit's vector is that unit, bit for bit`() throws {
            let values: [Vector<3, Double>] = [Vector(x: 2, y: 3, z: 6), Vector(x: -0.75, y: 0.25, z: -0.35), Vector(x: 1e-9, y: 7, z: -3)]
            for value in values {
                let unit = try value.unit
                #expect(try Unit(unit.vector).vector == unit.vector)
            }
        }

        @Test func `The zero vector and non-finite vectors have no unit`() {
            #expect(throws: Vector<3, Double>.Error.zero) { try Vector<3, Double>.zero.unit }
            #expect(throws: Vector<2, Double>.Error.nonfinite) { try Vector<2, Double>(x: .nan, y: 1).unit }
            #expect(throws: Vector<2, Double>.Error.nonfinite) { try Vector<2, Double>(x: .infinity, y: 1).unit }
        }

        @Test func `The axes are units at right angles in a right-handed frame`() {
            #expect(Unit.x.dot(.y) == 0 && Unit.y.dot(.z) == 0 && Unit.z.dot(.x) == 0)
            #expect(Unit.x.cross(.y) == Unit.z.vector)
            #expect(Unit.x.negated.vector == Vector(x: -1, y: 0, z: 0))
        }

        @Test func `The normal of two units is the unit of their cross product`() throws {
            let a = try Vector<3, Double>(x: 1, y: 2, z: 0.5).unit
            let b = try Vector<3, Double>(x: -0.3, y: 0.4, z: 2).unit
            let normal = a.normal(with: b)
            #expect(abs(normal.vector.length - 1) <= 4 * Double.ulpOfOne)
            #expect(abs(normal.dot(a)) < 1e-15 && abs(normal.dot(b)) < 1e-15)
            #expect(try normal == a.cross(b).unit)
        }

        @Test func `Two parallel units still have a normal: the cross with the axis least along them`() {
            #expect(Unit.y.normal(with: .y) == .z)
            #expect(Unit.y.negated.normal(with: .y) == .z)
            #expect(Unit.z.normal(with: .z) == Unit.y.negated)
            #expect(Unit.x.normal(with: .x) == Unit.z.negated)
        }

        @Test func `The axis least along two parallel units is the third where that component is the smallest`() throws {
            let slanted = try Vector<3, Double>(x: 3, y: 4, z: 0).unit
            #expect(try slanted.normal(with: slanted) == Vector<3, Double>(x: -4, y: 3, z: 0).unit)
        }

        @Test func `Two vectors without a direction, called units unchecked, have the zero vector as normal`() {
            let none = Unit(_unchecked: .zero)
            #expect(none.normal(with: none).vector == .zero)
        }

        @Test func `A vector keeps its components while its squared length is within eight roundings a component`() throws {
            let rounding = 24 * Double.ulpOfOne
            let within = Vector<3, Double>(x: (1 + rounding / 2).squareRoot(), y: 0, z: 0)
            #expect(try Unit(within).vector == within)
            let past = Vector<3, Double>(x: (1 + 2 * rounding).squareRoot(), y: 0, z: 0)
            #expect(try Unit(past) == .x)
        }
    }
}
