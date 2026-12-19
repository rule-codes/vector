#if Sequence
    public import Iterator

    extension Vector {
        @frozen public struct Iterator: Iterator::Iterator.`Protocol` {
            private let vector: Vector<N, Scalar>
            private let reverse: Bool
            private var position: Int = 0

            internal init(_ vector: Vector<N, Scalar>, reverse: Bool) {
                self.vector = vector
                self.reverse = reverse
            }
        }
    }

    extension Vector.Iterator {
        public typealias Element = Scalar
        public typealias Failure = Never

        public mutating func next() -> Scalar? {
            guard position < N else { return nil }
            let index = reverse ? N - 1 - position : position
            position += 1
            return vector.components[index]
        }
    }
#endif
