#if Sequence
    public import Sequence

    extension Vector: Sequenceable {
        public typealias Element = Scalar
    }
#endif
