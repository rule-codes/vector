extension Vector where Scalar: FloatingPoint {

    @inlinable
    @inline(always)
    public func divided(by divisor: Scalar) -> Self {
        var result = self
        for i in result.components.indices { result.components[i] /= divisor }
        return result
    }

    @inlinable
    public var length: Scalar {
        @inline(always) get { dot(self).squareRoot() }
    }

    @inlinable
    public var normalized: Self {
        get throws(Error) {
            var finite = true
            var largest: Scalar = .zero
            for index in components.indices {
                finite = finite && components[index].isFinite
                largest = Swift.max(largest, components[index].magnitude)
            }
            guard finite else { throw .nonfinite }
            guard largest > .zero else { throw .zero }
            let reduced = divided(by: largest)
            return reduced.divided(by: reduced.length)
        }
    }

    @inlinable
    public var unit: Unit {
        get throws(Error) { try Unit(self) }
    }

    @inlinable
    public func interpolated(to other: Self, at share: Scalar) -> Self {
        Self(InlineArray { component($0) * (1 - share) + other.component($0) * share })
    }
}
