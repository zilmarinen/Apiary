# Apiary

[![Platforms](https://img.shields.io/badge/platforms-iOS%20|%20Mac-lightgray.svg)]()
[![Swift 6.4](https://img.shields.io/badge/swift-6.4-red.svg?style=flat)](https://developer.apple.com/swift)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-red?style=flat)](https://www.swift.org/documentation/package-manager/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](https://opensource.org/licenses/MIT)

Apiary is a lightweight, Swift-based entity-component system. It provides a minimal scene graph for composing entities from reusable `Codable` components and driving them with ordered systems, so scenes can be built, updated and persisted as plain data.

Built on top of [Deltille]'s triangular and hexagonal grid systems, Apiary is designed for grid-based games, simulations and procedural generation tools.

## Features

- **Entity-Component Architecture**
  - Compose entities from lightweight `Codable` components
  - Built-in components for transforms, grids, models, cameras, bounding volumes and dirty state
  - Typed convenience protocols for ergonomic component access
- **Scene Graph Hierarchy**
  - Parent/child relationships with automatic grid inheritance
  - `Scene` root entity with an orthographic `Camera`
- **Systems**
  - `System` protocol for per-frame logic
  - Deterministic, ordered system updates via `scene.update()`
- **Grid Integration**
  - Triangular and hexagonal lattice support via Deltille
  - Orthographic camera bounds, view and projection matrices, and tile region queries
- **Persistence**
  - Full `Codable` support for encoding and decoding entire scenes
- **Dirty State Tracking**
  - `Soilable` protocol for marking and cleaning dirty entities
- **Unit Tested**
  - Backed by a suite of unit tests covering entities, components, systems and protocols

## Installation

To install using Swift Package Manager, add this to the `dependencies:` section in your `Package.swift` file:

```swift
.package(url: "https://github.com/zilmarinen/Apiary.git", branch: "main"),
```

### Requirements

- Swift 6.4+
- macOS 15+ / iOS 17+

### Dependencies

- [Deltille](https://github.com/zilmarinen/deltille) - a Swift library for working with hexagonal and triangular grid systems
- [Euclid](https://github.com/nicklockwood/Euclid) - a Swift library for creating and manipulating 3D geometry, used for vector and bounds operations
- [Swift Collections](https://github.com/apple/swift-collections) - an open-source package of data structure implementations, used for deterministic system ordering

## Usage

An `Entity` is composed of `Codable` components, and a `Scene` is a root `Entity` that owns an orthographic `Camera` and drives registered systems.

### Entities & Components

Every entity ships with `GridComponent`, `TransformComponent` and `SoilableComponent` by default. Attach additional components with `set(_:)` and access them through the typed convenience protocols:

```swift
import Apiary

let scene = Scene(2.0)

let entity = Entity()

entity.transform = .init([1.0, 0.0, 0.0])

entity.set(ModelComponent(mesh))

scene.add(child: entity)
```

### Custom Components

Conform a `Codable` struct to `Component` and register it to make it available for scene persistence:

```swift
struct HealthComponent: Component {
    
    static let componentID: String = "health"
    
    var value: Float
}

HealthComponent.register()

entity.set(HealthComponent(value: 100))

let health = entity.get(component: HealthComponent.self)
```

### Systems

A `System` receives the scene on each update. Systems are stored in an ordered registry, so updates run deterministically in the order they were registered:

```swift
struct HealthSystem: System {
    
    func update(scene: Scene) {
        
        for entity in scene.children(with: HealthComponent.self) {
            
            // ...
        }
    }
}

scene.set(HealthSystem())

scene.update()
```

### Persistence

Entities, components and the scene hierarchy are all `Codable`, so an entire scene can be serialized and restored:

```swift
let encoder = JSONEncoder()

let data = try encoder.encode(scene)

let restored = try JSONDecoder().decode(Scene.self, from: data)
```

## License

This project is licensed under the MIT License - see the [LICENSE.md](LICENSE.md) file for details.
