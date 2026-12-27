#if Shear
    public import Shear

    extension Shear {

        @inlinable
        public func applied(to vector: Vector<N, Scalar>) throws(Vector<N, Scalar>.Error) -> Vector<N, Scalar> {
            for index in vector.components.indices {
                guard vector.components[index].isFinite else { throw .nonfinite }
            }
            var shift: Scalar = .zero
            for index in vector.components.indices where index == source.underlying {
                shift = factor.value * vector.components[index]
            }
            var result = vector
            for index in result.components.indices where index == target.underlying {
                result.components[index] += shift
                guard result.components[index].isFinite else { throw .nonfinite }
            }
            return result
        }
    }
#endif
