#if Iterator
    public import Iterator

    extension Vector {
        @frozen public struct Iterator: Iterator::Iterator.`Protocol` {
            private let vector: Vector<N, Scalar>
            private let reverse: Bool
            private var position: Int = 0

            fileprivate init(_ vector: Vector<N, Scalar>, reverse: Bool) {
                self.vector = vector
                self.reverse = reverse
            }
        }

        // swift-linter:disable:next compound identifier
        // REASON: the name is the `makeIterator()` requirement of `Sequenceable` (and of `Swift.Sequence`); the
        // conformance is declared under the `Sequence` trait, in `Vector+Sequenceable.swift`.
        public consuming func makeIterator() -> Iterator { Iterator(self, reverse: false) }

        @frozen public struct Reversed {
            fileprivate let vector: Vector<N, Scalar>
        }

        public borrowing func reversed() -> Reversed { Reversed(vector: copy self) }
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

    extension Vector.Reversed {
        // swift-linter:disable:next compound identifier
        // REASON: the name is the `makeIterator()` requirement of `Sequenceable` (and of `Swift.Sequence`); the
        // conformance is declared under the `Sequence` trait, in `Vector+Sequenceable.swift`.
        public consuming func makeIterator() -> Vector<N, Scalar>.Iterator {
            Vector<N, Scalar>.Iterator(vector, reverse: true)
        }
    }

    extension Vector.Reversed {
        @available(*, deprecated, renamed: "Vector.Iterator")
        public typealias Iterator = Vector<N, Scalar>.Iterator
    }
#endif
