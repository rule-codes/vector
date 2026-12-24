extension Vector where N == 1 {
    @inlinable
    @inline(always)
    public init(x: Scalar) {
        self.init([x])
    }

    @inlinable
    public var x: Scalar {
        @inline(always) get { components[0] }
        @inline(always) set { components[0] = newValue }
    }
}
