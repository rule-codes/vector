#if Sequence
    public import Iterator

    extension Vector {
        @frozen public struct Iterator: Iterator::Iterator.`Protocol` {
            @usableFromInline internal let vector: Vector<N, Scalar>
            @usableFromInline internal let reverse: Bool
            @usableFromInline internal var position: Int = 0

            internal init(_ vector: Vector<N, Scalar>, reverse: Bool) {
                self.vector = vector
                self.reverse = reverse
            }
        }
    }

    extension Vector.Iterator {
        public typealias Element = Scalar
        public typealias Failure = Never

        @inlinable
        public mutating func next() -> Scalar? {
            guard position < N else { return nil }
            let index = reverse ? N &- 1 &- position : position
            position += 1
            return vector.component(index)
        }
    }
#endif
