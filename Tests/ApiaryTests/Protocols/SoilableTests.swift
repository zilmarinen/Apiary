//
//  SoilableTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Testing

@MainActor
struct SoilableTests {
    
    // MARK: Become Dirty
    
    @Test
    func becomeDirty() {
        
        let entity = Entity()
        
        #expect(entity.soilable.isDirty == false)
        
        entity.becomeDirty()
        
        #expect(entity.soilable.isDirty)
    }
    
    // MARK: Clean
    
    @Test
    func clean() {
        
        let entity = Entity()
        
        entity.becomeDirty()
        
        entity.clean()
        
        #expect(entity.soilable.isDirty == false)
    }
    
    @Test
    func cleanNoopWhenClean() {
        
        let entity = Entity()
        
        entity.clean()
        
        #expect(entity.soilable.isDirty == false)
    }
    
    // MARK: Setter
    
    @Test
    func soilableSetter() {
        
        let entity = Entity()
        
        entity.soilable = SoilableComponent(true)
        
        #expect(entity.soilable.isDirty)
    }
}
