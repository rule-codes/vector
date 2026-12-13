extension Vector where N == 2 {
    @inlinable
    public init(x: Scalar, y: Scalar) {
        self.init([x, y])
    }

    @inlinable
    public var x: Scalar {
        get { self[0] }
        set { self[0] = newValue }
    }

    @inlinable
    public var y: Scalar {
        get { self[1] }
        set { self[1] = newValue }
    }
}
