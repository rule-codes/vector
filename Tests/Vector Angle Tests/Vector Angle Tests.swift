#if Angle
    import Angle
    import Numeric
    import Testing
    import Vector
    import Vector_Angle

    enum `Vector Angle Tests` {}

    extension `Vector Angle Tests` {
        @Suite struct `A direction by azimuth and elevation` {
            typealias Unit = Vector<3, Double>.Unit

            @Test func `No azimuth and no elevation is ahead, a right elevation is up`() {
                let ahead = Unit(azimuth: 0, elevation: 0)
                #expect(ahead == .z)
                let up = Unit(azimuth: 0.7, elevation: Angle.Radian.Value(Double.pi / 2))
                #expect(abs(up.vector.y - 1) <= Double.ulpOfOne)
                #expect(abs(up.vector.x) < 1e-15 && abs(up.vector.z) < 1e-15)
            }

            @Test func `A right azimuth turns from ahead toward x`() {
                let side = Unit(azimuth: Angle.Radian.Value(Double.pi / 2), elevation: 0)
                #expect(abs(side.vector.x - 1) <= Double.ulpOfOne)
                #expect(abs(side.vector.z) < 1e-15)
            }

            @Test func `Every direction has length one up to rounding`() {
                for azimuth in stride(from: -3.0, through: 3.0, by: 0.37) {
                    for elevation in stride(from: -1.5, through: 1.5, by: 0.29) {
                        let unit = Unit(azimuth: Angle.Radian.Value(azimuth), elevation: Angle.Radian.Value(elevation))
                        #expect(abs(unit.vector.length - 1) <= 4 * Double.ulpOfOne)
                    }
                }
            }

            @Test func `The angles of a direction give that direction back`() throws {
                let cases: [(Vector<3, Double>, Double, Double)] = [
                    (Vector(x: 0, y: 1, z: 0.15), 0, 1.421906),
                    (Vector(x: -0.75, y: 0.25, z: -0.35), -2.007423, 0.293347),
                    (Vector(x: -0.55, y: 0.55, z: 0.62), -0.725640, 0.585887),
                    (Vector(x: 0.82, y: 0.08, z: 0.55), 0.979985, 0.080847),
                    (Vector(x: 0.35, y: -0.6, z: 0.7), 0.463648, -0.654073),
                ]
                for (direction, azimuth, elevation) in cases {
                    let expected = try direction.normalized
                    let unit = Unit(azimuth: Angle.Radian.Value(azimuth), elevation: Angle.Radian.Value(elevation))
                    #expect((unit.vector - expected).length < 2e-6)
                }
            }
        }
    }
#endif
