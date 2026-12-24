extension Vector where N == 3, Scalar: SignedNumeric {

    @inlinable
    @inline(__always)
    public func cross(_ other: Self) -> Self {
        Self([
            components[1] * other.components[2] - components[2] * other.components[1],
            components[2] * other.components[0] - components[0] * other.components[2],
            components[0] * other.components[1] - components[1] * other.components[0],
        ])
    }
}
