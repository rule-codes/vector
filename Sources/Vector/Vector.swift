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
    @inline(always)
    func component(_ index: Int) -> Scalar {
        components[index]
    }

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
        try Vector<N, Result>(InlineArray { (index: Int) throws(Failure) -> Result in try transform(component(index)) })
    }
}

extension Vector where Scalar: Numeric {
    @inlinable
    @inline(always)
    public func scaled(by factor: Scalar) -> Self {
        var result = self
        for i in result.components.indices { result.components[i] *= factor }
        return result
    }

    @inlinable
    @inline(always)
    public func dot(_ other: Self) -> Scalar {
        guard !components.isEmpty else { return .zero }
        var result = product(0, with: other, 0)
        for i in components.indices where i > 0 { result += product(i, with: other, i) }
        return result
    }

    @inlinable
    @inline(always)
    func product(_ index: Int, with other: Self, _ position: Int) -> Scalar {
        component(index) * other.component(position)
    }
}

#if !hasFeature(Embedded)
    extension Vector: Encodable where Scalar: Encodable {

        @inlinable
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.unkeyedContainer()
            for index in components.indices {
                try container.encode(components[index])
            }
        }
    }

    extension Vector: Decodable where Scalar: Decodable {

        @inlinable
        public init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            guard N >= 0 else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "No vector has \(N) components"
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
        for i in result.components.indices { result.components[i] += rhs.component(i) }
        return result
    }
    @inlinable
    @inline(always)
    public static func - (lhs: Self, rhs: Self) -> Self {
        var result = lhs
        for i in result.components.indices { result.components[i] -= rhs.component(i) }
        return result
    }
}

extension Vector: Swift::Equatable where Scalar: Swift::Equatable {
    @inlinable
    @inline(always)
    public static func == (lhs: Self, rhs: Self) -> Bool {
        for i in lhs.components.indices where lhs.components[i] != rhs.component(i) { return false }
        return true
    }
}

extension Vector: Swift::Hashable where Scalar: Swift::Hashable {
    @inlinable
    @inline(always)
    public func hash(into hasher: inout Hasher) {
        for i in components.indices { hasher.combine(components[i]) }
    }
}
