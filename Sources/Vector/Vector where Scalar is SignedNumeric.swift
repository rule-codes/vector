extension Vector where Scalar: SignedNumeric {

    @inlinable
    @inline(always)
    public static prefix func - (vector: Self) -> Self {
        var result = vector
        for i in result.components.indices { result.components[i].negate() }
        return result
    }
}
