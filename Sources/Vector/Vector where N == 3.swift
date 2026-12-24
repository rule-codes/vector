extension Vector where N == 3 {
    @inlinable
    public init(x: Scalar, y: Scalar, z: Scalar) {
        self.init([x, y, z])
    }

    @inlinable
    public var x: Scalar {
        get { components[0] }
        set { components[0] = newValue }
    }

    @inlinable
    public var y: Scalar {
        get { components[1] }
        set { components[1] = newValue }
    }

    @inlinable
    public var z: Scalar {
        get { components[2] }
        set { components[2] = newValue }
    }
}
