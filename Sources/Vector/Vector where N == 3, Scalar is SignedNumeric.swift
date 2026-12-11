extension Vector where N == 3, Scalar: SignedNumeric {

    @inlinable
    public func cross(_ other: Self) -> Self {
        Self([
            self[1] * other[2] - self[2] * other[1],
            self[2] * other[0] - self[0] * other[2],
            self[0] * other[1] - self[1] * other[0],
        ])
    }
}
