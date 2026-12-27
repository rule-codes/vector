#if Shear
    public import Shear

    extension Shear {

        @inlinable
        public func applied(to vector: Vector<N, Scalar>) throws(Vector<N, Scalar>.Error) -> Vector<N, Scalar> {
            for index in 0..<N {
                guard vector.components[index].isFinite else { throw .nonfinite }
            }
            var result = vector
            let value = vector.components[target.underlying] + factor.value * vector.components[source.underlying]
            guard value.isFinite else { throw .nonfinite }
            result.components[target.underlying] = value
            return result
        }
    }
#endif
