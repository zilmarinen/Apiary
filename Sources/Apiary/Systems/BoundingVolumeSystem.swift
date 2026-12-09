//
//  BoundingVolumeSystem.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille
import Euclid

public struct BoundingVolumeSystem<T: Tile>: System {
    
    public func update(scene: Scene) {
        
        let entities = scene.children(with: BoundingVolumeComponent<T>.self)
        
        for entity in entities {
            
            guard entity.soilable.isDirty,
                  let component = entity.get(component: BoundingVolumeComponent<T>.self) else {
                
                fatalError("Missing Entity Component: [\(String(describing: self))]")
            }
            
            //
        }
    }
}
