//
//  HasGridTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Testing

@MainActor
struct HasGridTests {
    
    // MARK: Setter
    
    @Test
    func gridSetter() {
        
        let entity = Entity()
        
        entity.clean()
        
        entity.grid = GridComponent(2.0)
        
        #expect(entity.grid.lattice == 2.0)
        
        #expect(entity.soilable.isDirty)
    }
    
    @Test
    func gridSetterNoopWhenSameLattice() {
        
        let entity = Entity()
        
        entity.clean()
        
        entity.grid = GridComponent(1.0)
        
        #expect(entity.soilable.isDirty == false)
    }
    
    // MARK: Propagation
    
    @Test
    func gridSetterPropagatesToChildren() {
        
        let parent = Entity()
        let child = Entity()
        let grandchild = Entity()
        
        parent.add(child: child)
        child.add(child: grandchild)
        
        parent.grid = GridComponent(2.0)
        
        #expect(parent.grid.lattice == 2.0)
        
        #expect(child.grid.lattice == 2.0)
        
        #expect(grandchild.grid.lattice == 2.0)
        
        #expect(child.soilable.isDirty)
        
        #expect(grandchild.soilable.isDirty)
    }
}
