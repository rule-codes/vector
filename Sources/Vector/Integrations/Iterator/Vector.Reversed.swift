#if Sequence
    extension Vector {
        @frozen public struct Reversed {
            internal let vector: Vector<N, Scalar>
        }

        public borrowing func reversed() -> Reversed { Reversed(vector: copy self) }
    }
#endif
