extension Vector where Scalar: FloatingPoint {
    @frozen public struct Unit {
        public let vector: Vector<N, Scalar>

        @inlinable
        public init(_unchecked vector: Vector<N, Scalar>) {
            self.vector = vector
        }

        @inlinable
        public init(_ vector: Vector<N, Scalar>) throws(Vector<N, Scalar>.Error) {
            let square = vector.dot(vector)
            if (square - 1).magnitude <= Scalar(8 * N) * .ulpOfOne {
                self.vector = vector
            } else {
                self.vector = try vector.normalized
            }
        }
    }
}

extension Vector.Unit: Swift::Sendable where Scalar: Swift::Sendable {}

extension Vector.Unit: Swift::Equatable {
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.vector == rhs.vector
    }
}

extension Vector.Unit: Swift::Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(vector)
    }
}

extension Vector.Unit {
    @inlinable
    public var negated: Self {
        Self(_unchecked: vector.map { -$0 })
    }

    @inlinable
    public func dot(_ other: Self) -> Scalar {
        vector.dot(other.vector)
    }
}

extension Vector.Unit where N == 3 {
    @inlinable
    public static var x: Self { Self(_unchecked: Vector([1, 0, 0])) }

    @inlinable
    public static var y: Self { Self(_unchecked: Vector([0, 1, 0])) }

    @inlinable
    public static var z: Self { Self(_unchecked: Vector([0, 0, 1])) }

    @inlinable
    public func cross(_ other: Self) -> Vector<3, Scalar> {
        vector.cross(other.vector)
    }

    @inlinable
    public func normal(with other: Self) -> Self {
        let product = vector.cross(other.vector)
        do throws(Vector<3, Scalar>.Error) { return try Self(product) } catch {}
        let (x, y, z) = (other.vector[0].magnitude, other.vector[1].magnitude, other.vector[2].magnitude)
        let axis: Self = x <= y && x <= z ? .x : (y <= z ? .y : .z)
        do throws(Vector<3, Scalar>.Error) {
            return try Self(axis.vector.cross(other.vector))
        } catch {
            return Self(_unchecked: product)
        }
    }
}
