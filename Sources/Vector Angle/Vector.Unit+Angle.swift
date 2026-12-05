#if Angle
    public import Angle
    public import Vector

    extension Vector.Unit where N == 3, Scalar: BinaryFloatingPoint & Trigonometry.Circular {
        @inlinable
        public init(azimuth: Angle.Radian.Value<Scalar>, elevation: Angle.Radian.Value<Scalar>) {
            let level = Scalar.cos(elevation.underlying)
            self.init(
                _unchecked: Vector([
                    level * Scalar.sin(azimuth.underlying),
                    Scalar.sin(elevation.underlying),
                    level * Scalar.cos(azimuth.underlying),
                ])
            )
        }
    }
#endif
