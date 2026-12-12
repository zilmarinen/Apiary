//
//  HierarchyTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Testing

@MainActor
struct HierarchyTests {
    
    // MARK: Add
    
    @Test
    func addChild() {
        
        let parent = Entity()
        let child = Entity()
        
        parent.add(child: child)
        
        #expect(parent.children.contains(child))
        
        #expect(child.parent === parent)
    }
    
    @Test
    func addChildCopiesGrid() {
        
        let parent = Entity(2.0)
        let child = Entity()
        
        parent.add(child: child)
        
        #expect(child.grid.lattice == 2.0)
    }
    
    @Test
    func addChildNoopWhenParented() {
        
        let first = Entity()
        let second = Entity()
        let child = Entity()
        
        first.add(child: child)
        
        second.add(child: child)
        
        #expect(first.children.contains(child))
        
        #expect(second.children.contains(child) == false)
        
        #expect(child.parent === first)
    }
    
    @Test
    func addChildNoopWhenAlreadyChild() {
        
        let parent = Entity()
        let child = Entity()
        
        parent.add(child: child)
        
        parent.add(child: child)
        
        #expect(parent.children.count == 1)
    }
    
    // MARK: Remove
    
    @Test
    func removeFromParent() {
        
        let parent = Entity()
        let child = Entity()
        
        parent.add(child: child)
        
        child.removeFromParent()
        
        #expect(parent.children.contains(child) == false)
        
        #expect(child.parent == nil)
    }
    
    @Test
    func removeFromParentNoopWhenRoot() {
        
        let entity = Entity()
        
        entity.removeFromParent()
        
        #expect(entity.parent == nil)
    }
}
