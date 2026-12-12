//
//  SystemRegistryTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Testing

@MainActor
struct SystemRegistryTests {
    
    // MARK: Default
    
    @Test
    func systemRegistryDefault() {
        
        let registry = SystemRegistry()
        
        #expect(registry.registry.count == 1)
        
        #expect(registry.get(system: BoundingVolumeSystem<Triangle>.self) != nil)
    }
    
    // MARK: Set / Get / Remove
    
    @Test
    func systemRegistrySetGetRemove() {
        
        let registry = SystemRegistry()
        let log = CallLog()
        
        #expect(registry.get(system: RecordingSystem.self) == nil)
        
        registry.set(RecordingSystem(name: "test",
                                     log: log))
        
        #expect(registry.get(system: RecordingSystem.self) != nil)
        
        registry.remove(system: RecordingSystem.self)
        
        #expect(registry.get(system: RecordingSystem.self) == nil)
    }
    
    // MARK: Ordering
    
    @Test
    func systemRegistryOrdering() {
        
        let registry = SystemRegistry()
        let log = CallLog()
        
        registry.set(AlphaSystem(log: log))
        
        registry.set(BetaSystem(log: log))
        
        let names = registry.registry.values
            .map { String(describing: type(of: $0)) }
        
        #expect(names == ["BoundingVolumeSystem<Triangle>", "AlphaSystem", "BetaSystem"])
    }
}
