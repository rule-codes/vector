@frozen public struct Vector<let N: Int, Scalar> {
    public var components: InlineArray<N, Scalar>

    @inlinable
    @inline(always)
    public init(_ components: consuming InlineArray<N, Scalar>) {
        self.components = components
    }
}

extension Vector: Swift::Sendable where Scalar: Swift::Sendable {}

extension Vector {
    @inlinable
    public init(repeating value: Scalar) {
        self.components = InlineArray(repeating: value)
    }

    @inlinable
    @inline(always)
    public subscript(position: Finite.Ordinal<N>) -> Scalar {
        get { components[position] }
        set { components[position] = newValue }
    }

    @inlinable
    public func map<Result, Failure: Swift::Error>(
        _ transform: (Scalar) throws(Failure) -> Result
    ) throws(Failure) -> Vector<N, Result> {
        try Vector<N, Result>(InlineArray { (index: Int) throws(Failure) -> Result in try transform(components[index]) })
    }
}

extension Vector where Scalar: Numeric {
    @inlinable
    @inline(always)
    public func scaled(by factor: Scalar) -> Self {
        var result = self
        for i in 0..<N { result.components[i] *= factor }
        return result
    }

    @inlinable
    @inline(always)
    public func dot(_ other: Self) -> Scalar {
        guard N > 0 else { return .zero }
        var result = components[0] * other.components[0]
        for i in 1..<N { result += components[i] * other.components[i] }
        return result
    }
}

#if !hasFeature(Embedded)
    extension Vector: Encodable where Scalar: Encodable {

        @inlinable
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.unkeyedContainer()
            for index in 0..<N {
                try container.encode(components[index])
            }
        }
    }

    extension Vector: Decodable where Scalar: Decodable {

        @inlinable
        public init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            if let count = container.count, count != N {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Expected exactly \(N) vector components"
                )
            }
            let components: InlineArray<N, Scalar> = try InlineArray { _ in
                try container.decode(Scalar.self)
            }
            guard container.isAtEnd else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Expected exactly \(N) vector components"
                )
            }
            self.init(components)
        }
    }
#endif

extension Vector: Swift::AdditiveArithmetic where Scalar: Swift::AdditiveArithmetic {
    @inlinable
    public static var zero: Self { Self(repeating: .zero) }
    @inlinable
    @inline(always)
    public static func + (lhs: Self, rhs: Self) -> Self {
        var result = lhs
        for i in 0..<N { result.components[i] += rhs.components[i] }
        return result
    }
    @inlinable
    @inline(always)
    public static func - (lhs: Self, rhs: Self) -> Self {
        var result = lhs
        for i in 0..<N { result.components[i] -= rhs.components[i] }
        return result
    }
}

extension Vector: Swift::Equatable where Scalar: Swift::Equatable {
    @inlinable
    @inline(always)
    public static func == (lhs: Self, rhs: Self) -> Bool {
        for i in 0..<N where lhs.components[i] != rhs.components[i] { return false }
        return true
    }
}

extension Vector: Swift::Hashable where Scalar: Swift::Hashable {
    @inlinable
    @inline(always)
    public func hash(into hasher: inout Hasher) {
        for i in (0..<N) { hasher.combine(components[i]) }
    }
}
