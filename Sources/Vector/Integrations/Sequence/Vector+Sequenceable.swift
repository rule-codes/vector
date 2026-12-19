#if Sequence
    public import Sequence

    extension Vector: Sequenceable {
        public typealias Element = Scalar

        public consuming func makeIterator() -> Iterator { Iterator(self, reverse: false) }
    }
#endif
