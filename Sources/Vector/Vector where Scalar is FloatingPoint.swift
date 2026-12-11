extension Vector where Scalar: FloatingPoint {

    @inlinable
    public var length: Scalar {
        dot(self).squareRoot()
    }

    @inlinable
    public var normalized: Self {
        get throws(Error) {
            var finite = true
            var largest: Scalar = .zero
            for index in (0..<N) {
                finite = finite && components[index].isFinite
                largest = Swift.max(largest, components[index].magnitude)
            }
            guard finite else { throw .nonfinite }
            guard largest > .zero else { throw .zero }
            let reduced = Self(InlineArray { components[$0] / largest })
            let length = reduced.length
            return Self(InlineArray { reduced.components[$0] / length })
        }
    }

    @inlinable
    public var unit: Unit {
        get throws(Error) { try Unit(self) }
    }

    @inlinable
    public func interpolated(to other: Self, at share: Scalar) -> Self {
        Self(InlineArray { components[$0] * (1 - share) + other.components[$0] * share })
    }
}
