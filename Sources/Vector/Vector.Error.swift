extension Vector {

    @frozen public enum Error: Swift::Error, Hashable, Sendable {
        case zero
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
