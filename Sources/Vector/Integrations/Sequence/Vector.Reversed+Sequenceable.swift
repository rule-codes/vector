#if Sequence
    public import Sequence

    extension Vector.Reversed: Sequenceable {
        public typealias Element = Scalar
    }
#endif
