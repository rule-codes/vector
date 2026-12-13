extension Vector where N == 1 {
    @inlinable
    public init(x: Scalar) {
        self.init([x])
    }

    @inlinable
    public var x: Scalar {
        get { self[0] }
        set { self[0] = newValue }
    }
}
