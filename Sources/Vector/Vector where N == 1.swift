extension Vector where N == 1 {
    @inlinable
    public init(x: Scalar) {
        self.init([x])
    }

    @inlinable
    public var x: Scalar {
        get { components[0] }
        set { components[0] = newValue }
    }
}
