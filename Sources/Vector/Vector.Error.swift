extension Vector {

    @frozen public enum Error: Swift::Error, Hashable, Sendable {
        case zero
        case nonfinite
    }
}
