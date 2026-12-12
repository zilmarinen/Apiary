//
//  EntityTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Foundation
import simd
import Testing

@MainActor
struct EntityTests {
    
    // MARK: Init
    
    @Test
    func entityDefaultComponents() {
        
        let entity = Entity()
        
        #expect(entity.grid.lattice == 1.0)
        
        #expect(entity.soilable.isDirty == false)
        
        #expect(entity.transform.position == .zero)
    }
    
    @Test
    func entityCustomLattice() {
        
        let entity = Entity(2.0)
        
        #expect(entity.grid.lattice == 2.0)
    }
    
    // MARK: ID
    
    @Test
    func entityUniqueIDs() {
        
        let first = Entity()
        let second = Entity()
        
        #expect(first.id != second.id)
    }
    
    // MARK: Equality
    
    @Test
    func entityEquality() {
        
        let entity = Entity()
        
        #expect(entity == entity)
        
        #expect(entity != Entity())
    }
    
    // MARK: Hashing
    
    @Test
    func entityHashing() {
        
        let entity = Entity()
        
        #expect(entity.hashValue == entity.hashValue)
    }
    
    // MARK: Components
    
    @Test
    func entitySetGetHasRemove() {
        
        let entity = Entity()
        
        #expect(entity.has(component: ModelComponent.self) == false)
        
        entity.set(ModelComponent(nil, true))
        
        #expect(entity.has(component: ModelComponent.self))
        
        #expect(entity.get(component: ModelComponent.self)?.isHidden == true)
        
        entity.remove(component: ModelComponent.self)
        
        #expect(entity.has(component: ModelComponent.self) == false)
    }
    
    @Test
    func entityOverwriteComponent() {
        
        let entity = Entity()
        
        entity.set(GridComponent(2.0))
        
        #expect(entity.grid.lattice == 2.0)
    }
    
    // MARK: Children
    
    @Test
    func entityChildrenWithComponent() {
        
        let root = Entity()
        let first = Entity()
        let second = Entity()
        let grandchild = Entity()
        
        root.add(child: first)
        root.add(child: second)
        first.add(child: grandchild)
        
        first.set(ModelComponent())
        grandchild.set(ModelComponent())
        
        let matches = root.children(with: ModelComponent.self)
        
        #expect(matches == [first, grandchild])
    }
    
    @Test
    func entityChildrenWithComponentNone() {
        
        let root = Entity()
        
        #expect(root.children(with: ModelComponent.self).isEmpty)
    }
    
    // MARK: Codable
    
    @Test
    func entityCodableRoundTrip() throws {
        
        let entity = Entity(2.0)
        
        let child = Entity()
        
        entity.add(child: child)
        
        child.set(ModelComponent(nil, true))
        
        entity.transform = TransformComponent(.init(1.0, 0.0, 2.0))
        
        let data = try JSONEncoder().encode(entity)
        
        let decoded = try JSONDecoder().decode(Entity.self,
                                               from: data)
        
        #expect(decoded.id == entity.id)
        
        #expect(decoded.grid.lattice == 2.0)
        
        #expect(decoded.transform.position == entity.transform.position)
        
        #expect(decoded.children.count == entity.children.count)
        
        if let child = decoded.children.first(where: { $0.has(component: ModelComponent.self) }) {
            
            #expect(child.parent === decoded)
            
            #expect(child.grid.lattice == 2.0)
            
            #expect(child.get(component: ModelComponent.self)?.isHidden == true)
        }
    }
}
