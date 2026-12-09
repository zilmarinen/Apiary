//
//  HasTransform.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public protocol HasTransform: Entity {
    
    var transform: TransformComponent { get }
}

public extension HasTransform {
    
    var transform: TransformComponent {
        
        get {
            
            guard let component = get(component: TransformComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            set(newValue)
            
            soilable.becomeDirty()
        }
    }
}
