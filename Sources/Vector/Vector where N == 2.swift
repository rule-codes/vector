extension Vector where N == 2 {
    @inlinable
    @inline(always)
    public init(x: Scalar, y: Scalar) {
        self.init([x, y])
    }

    @inlinable
    public var x: Scalar {
        @inline(always) get { components[0] }
        @inline(always) set { components[0] = newValue }
    }

    @inlinable
    public var y: Scalar {
        @inline(always) get { components[1] }
        @inline(always) set { components[1] = newValue }
    }
}
