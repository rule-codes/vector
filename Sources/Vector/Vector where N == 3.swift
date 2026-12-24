extension Vector where N == 3 {
    @inlinable
    @inline(always)
    public init(x: Scalar, y: Scalar, z: Scalar) {
        self.init([x, y, z])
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

    @inlinable
    public var z: Scalar {
        @inline(always) get { components[2] }
        @inline(always) set { components[2] = newValue }
    }
}
