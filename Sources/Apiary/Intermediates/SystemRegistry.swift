//
//  SystemRegistry.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille

@MainActor
internal class SystemRegistry {
    
    internal private(set) var registry: [ObjectIdentifier: any System] = [
        
        ObjectIdentifier(BoundingVolumeSystem<Triangle>.self) : BoundingVolumeSystem<Triangle>()
    ]
}

internal extension SystemRegistry {
    
    func get<T: System>(system _: T.Type) -> T? {
        
        let key = ObjectIdentifier(T.self)
        
        return registry[key] as? T
    }
    
    func remove<T: System>(system _: T.Type) {
        
        let key = ObjectIdentifier(T.self)
        
        registry.removeValue(forKey: key)
    }
    
    func set<T: System>(_ system: T) {
        
        let key = ObjectIdentifier(T.self)
        
        registry[key] = system
    }
}
