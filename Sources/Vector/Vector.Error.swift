extension Vector {

    /// Why a vector has no direction to give.
    public enum Error: Swift::Error, Hashable, Sendable {
        /// Every component is zero.
        case zero
        /// A component is infinite or NaN.
        case nonfinite
    }
}

#if Shear
    extension Vector.Error {
        @available(*, deprecated, renamed: "nonfinite")
        public static var nonfiniteCoordinate: Self { .nonfinite }
    }

    extension Shear {
        @available(*, deprecated, renamed: "Vector.Error")
        public typealias ApplicationError = Vector<N, Scalar>.Error
    }
#endif
