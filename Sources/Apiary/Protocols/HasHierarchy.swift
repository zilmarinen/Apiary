//
//  HasHierarchy.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public protocol HasHierarchy: Entity {
    
    var parent: Entity? { get }
    var children: Set<Entity> { get }
}

public extension HasHierarchy {
    
    func add(child entity: Entity) {
        
        guard entity.parent == nil,
              children.firstIndex(of: entity) == nil else { return }
        
        entity.parent = self
        entity.grid = grid
        
        children.insert(entity)
    }
    
    func removeFromParent() {
        
        guard let parent,
              let index = parent.children.firstIndex(of: self) else { return }
        
        parent.children.remove(at: index)
        
        self.parent = nil
    }
}
