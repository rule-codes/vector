#if Sequence
    public import Sequence

    extension Vector.Reversed: Sequenceable {
        public typealias Element = Scalar

        public consuming func makeIterator() -> Vector<N, Scalar>.Iterator {
            Vector<N, Scalar>.Iterator(vector, reverse: true)
        }
    }
#endif
