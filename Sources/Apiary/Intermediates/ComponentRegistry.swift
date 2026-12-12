//
//  ComponentRegistry.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Deltille

@MainActor
internal struct ComponentRegistry {
    
    internal private(set) static var registry: [String: any Component.Type] =
        [BoundingVolumeComponent<Hexagon>.componentID: BoundingVolumeComponent<Hexagon>.self,
         BoundingVolumeComponent<Triangle>
             .componentID: BoundingVolumeComponent<Triangle>.self,
         CameraComponent.componentID: CameraComponent.self,
         GridComponent.componentID: GridComponent.self,
         ModelComponent.componentID: ModelComponent.self,
         SoilableComponent.componentID: SoilableComponent.self,
         TransformComponent.componentID: TransformComponent.self]
}

internal extension ComponentRegistry {
    
    static func register<T: Component>(component type: T.Type) {
        
        registry[type.componentID] = type
    }
}
