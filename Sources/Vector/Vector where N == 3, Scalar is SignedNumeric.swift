extension Vector where N == 3, Scalar: SignedNumeric {

    @inlinable
    @inline(always)
    public func cross(_ other: Self) -> Self {
        Self([
            minor(with: other, 1, 2),
            minor(with: other, 2, 0),
            minor(with: other, 0, 1),
        ])
    }

    @inlinable
    @inline(always)
    func minor(with other: Self, _ first: Int, _ second: Int) -> Scalar {
        product(first, with: other, second) - product(second, with: other, first)
    }
}
