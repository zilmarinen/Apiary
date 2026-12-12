//
//  ComponentRegistryTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Testing

@MainActor
struct ComponentRegistryTests {
    
    // MARK: Default
    
    @Test
    func componentRegistryDefault() {
        
        #expect((ComponentRegistry.registry[GridComponent.componentID] as? GridComponent.Type) == GridComponent.self)
        
        #expect((ComponentRegistry.registry[TransformComponent.componentID] as? TransformComponent.Type) == TransformComponent.self)
        
        #expect((ComponentRegistry.registry[ModelComponent.componentID] as? ModelComponent.Type) == ModelComponent.self)
        
        #expect((ComponentRegistry.registry[SoilableComponent.componentID] as? SoilableComponent.Type) == SoilableComponent.self)
        
        #expect((ComponentRegistry.registry[BoundingVolumeComponent<Triangle>.componentID] as? BoundingVolumeComponent<Triangle>.Type) ==
            BoundingVolumeComponent<Triangle>.self)
        
        #expect((ComponentRegistry.registry[BoundingVolumeComponent<Hexagon>.componentID] as? BoundingVolumeComponent<Hexagon>.Type) ==
            BoundingVolumeComponent<Hexagon>.self)
    }
    
    // MARK: Register
    
    @Test
    func componentRegistryRegister() {
        
        #expect(ComponentRegistry.registry[TestComponent.componentID] == nil)
        
        TestComponent.register()
        
        #expect((ComponentRegistry.registry[TestComponent.componentID] as? TestComponent.Type) == TestComponent.self)
    }
}
