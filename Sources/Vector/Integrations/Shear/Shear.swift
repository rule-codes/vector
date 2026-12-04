#if Shear
    public import Shear

    extension Shear {

        /// The vector with the target component changed to `target + factor * source`.
        ///
        /// It throws `Vector.Error.nonfinite` when a component of `vector` is infinite or NaN, also
        /// one the shear does not touch, and when the new target value is not finite.
        @inlinable
        public func applied(to vector: Vector<N, Scalar>) throws(Vector<N, Scalar>.Error) -> Vector<N, Scalar> {
            for index in 0..<N {
                guard vector.components[index].isFinite else { throw .nonfinite }
            }
            var result = vector
            let value = vector[target.ordinal] + factor.value * vector[source.ordinal]
            guard value.isFinite else { throw .nonfinite }
            result[target.ordinal] = value
            return result
        }
    }
#endif
