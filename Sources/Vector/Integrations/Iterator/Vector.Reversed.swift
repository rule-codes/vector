#if Iterator
    extension Vector {
        @frozen public struct Reversed {
            internal let vector: Vector<N, Scalar>

            internal init(vector: Vector<N, Scalar>) {
                self.vector = vector
            }
        }

        public borrowing func reversed() -> Reversed { Reversed(vector: copy self) }
    }

    extension Vector.Reversed {
        // swift-linter:disable:next compound identifier
        // REASON: the name is the `makeIterator()` requirement of `Sequenceable` (and of `Swift.Sequence`); the
        // conformance is declared under the `Sequence` trait, in `Vector.Reversed+Sequenceable.swift`.
        public consuming func makeIterator() -> Vector<N, Scalar>.Iterator {
            Vector<N, Scalar>.Iterator(vector, reverse: true)
        }
    }
#endif
