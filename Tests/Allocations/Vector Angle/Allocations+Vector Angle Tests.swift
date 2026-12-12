#if (os(macOS) || os(Linux)) && !DEBUG
    import Angle
    import Benchmark
    import Tagged
    import Testing
    import Vector
    import Vector_Angle

    extension Allocations {
        @Test
        func `Vector Unit azimuth elevation by hand`() {
            let azimuth: Angle.Radian.Value<Double> = Tagged(_unchecked: 0.7)
            let elevation: Angle.Radian.Value<Double> = Tagged(_unchecked: 0.3)
            Self.record("Vector.Unit.init(azimuth:elevation:)", expected: 0) {
                Benchmark.consume(Vector<3, Double>.Unit(azimuth: azimuth, elevation: elevation))
            }
        }
    }
#endif
