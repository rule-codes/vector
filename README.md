# vector

Use this package when you need a fixed-dimension tuple of scalars stored inline, with the dimension N checked at compile time, and componentwise arithmetic, dot product, length, direction, cross product, interpolation, coding and traversal on it.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/vector", branch: "main")`
- `.product(name: "Vector", package: "vector")`
- `.product(name: "Vector Angle", package: "vector")`, which needs `traits: ["Angle"]` on the `.package` line

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Vector` (library)
- `Vector Angle` (library)

## Traits

- `Angle`
- `Shear`
- `Iterator`
- `Sequence`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Vector

- `Vector` (struct)
- `Vector.Element` (typealias)
- `Vector.Error` (enum)
- `Vector.Iterator` (struct)
- `Vector.Iterator.Element` (typealias)
- `Vector.Iterator.Failure` (typealias)
- `Vector.Reversed` (struct)
- `Vector.Reversed.Element` (typealias)
- `Vector.Unit` (struct)
