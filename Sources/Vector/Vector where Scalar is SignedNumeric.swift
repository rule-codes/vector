extension Vector where Scalar: SignedNumeric {

    @inlinable
    @inline(__always)
    public static prefix func - (vector: Self) -> Self {
        var result = vector
        for i in 0..<N { result.components[i].negate() }
        return result
    }
}
