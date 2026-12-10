//
//  Entity.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Foundation

@MainActor
open class Entity: @MainActor Codable, Hashable, HasGrid, HasTransform, HasHierarchy, Sendable, Soilable {
    
    private enum CodingKeys: CodingKey {
        
        case children
        case components
        case id
    }
    
    private var components = ComponentCollection()
    
    public internal(set) weak var parent: Entity?
    public internal(set) var children: Set<Entity> = []
    
    public let id: UUID
    
    public init(_ lattice: Double = 1.0) {
        
        self.id = .init()
        
        set(GridComponent(lattice))
        set(SoilableComponent())
        set(TransformComponent())
    }
    
    public required init(from decoder: any Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.children = try container.decode(Set<Entity>.self,
                                             forKey: .children)
        
        self.components = try container.decode(ComponentCollection.self,
                                               forKey: .components)
        
        self.id = try container.decode(UUID.self,
                                       forKey: .id)
        
        for child in children {
            
            child.parent = self
        }
    }
    
    open func encode(to encoder: any Encoder) throws {
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(children,
                             forKey: .children)
        
        try container.encode(components,
                             forKey: .components)
        
        try container.encode(id,
                             forKey: .id)
    }
    
    open nonisolated func hash(into hasher: inout Hasher) {
        
        hasher.combine(id)
    }
}

public extension Entity {
    
    nonisolated static func == (lhs: Entity,
                                rhs: Entity) -> Bool {
        
        lhs.id == rhs.id
    }
}

public extension Entity {
    
    // MARK: Components
    
    func children<T: Component>(with type: T.Type) -> Set<Entity> {
        
        children.reduce(into: Set<Entity>()) { result, child in
            
            if child.has(component: type) {
                
                result.insert(child)
            }
            
            result.formUnion(child.children(with: type))
        }
    }
    
    func get<T: Component>(component type: T.Type) -> T? {
        
        components.get(component: type)
    }
    
    func has<T: Component>(component type: T.Type) -> Bool {
        
        components.has(component: type)
    }
    
    func remove(component type: (some Component).Type) {
        
        components.remove(component: type)
    }
    
    func set(_ component: some Component) {
        
        components.set(component)
    }
}
