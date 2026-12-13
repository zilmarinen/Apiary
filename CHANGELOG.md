# CHANGELOG

## [0.1.0](https://github.com/zilmarinen/Apiary/releases/tag/0.1.0) (13/12/2026)

- Introduce `Entity` type

    - `UUID` identity with `Hashable` and `Codable` conformance
    - Parent/child hierarchy with grid inheritance
    - Component collection with `get`, `set`, `has` and `remove` accessors
    - Recursive child queries by component type

- Introduce `Scene` type

    - Root entity with an orthographic `Camera`
    - Ordered system registry for deterministic updates
    - `update()` loop for driving systems

- Introduce `Camera` entity

    - Orthographic viewport with near and far planes
    - Bounds, view, projection and view-projection matrices
    - Tile region query for the visible lattice

- Introduce `Component` protocol

    - `Codable` components identified by a stable `componentID`
    - Registration for scene persistence

- Introduce Components

    - `TransformComponent`
    - `GridComponent`
    - `ModelComponent`
    - `CameraComponent`
    - `SoilableComponent`
    - `BoundingVolumeComponent`

- Introduce `System` protocol

- Introduce `BoundingVolumeSystem`

- Introduce convenience protocols

    - `HasTransform`
    - `HasGrid`
    - `HasModel`
    - `HasOrthographicCamera`
    - `HasBoundingVolume`
    - `HasHierarchy`
    - `Soilable`

- Introduce `Mesh` and `Vertex` intermediate types

- Add matrix extensions for orthographic cameras

- Introduce unit tests
