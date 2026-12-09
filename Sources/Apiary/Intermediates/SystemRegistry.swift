//
//  SystemRegistry.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille
import OrderedCollections

@MainActor
internal class SystemRegistry {
    
    internal private(set) var registry: OrderedDictionary<ObjectIdentifier, any System> = [
        
        ObjectIdentifier(BoundingVolumeSystem<Triangle>.self): BoundingVolumeSystem<Triangle>()
    ]
}

internal extension SystemRegistry {
    
    func get<T: System>(system _: T.Type) -> T? {
        
        registry[ObjectIdentifier(T.self)] as? T
    }
    
    func remove<T: System>(system _: T.Type) {
        
        registry.removeValue(forKey: ObjectIdentifier(T.self))
    }
    
    func set<T: System>(_ system: T) {
        
        registry[ObjectIdentifier(T.self)] = system
    }
}
