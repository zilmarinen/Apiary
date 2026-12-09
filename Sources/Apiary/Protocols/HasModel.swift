//
//  HasModel.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public protocol HasModel: Entity {
    
    var model: ModelComponent { get }
}

public extension HasModel {
    
    var model: ModelComponent {
        
        get {
            
            guard let component = get(component: ModelComponent.self) else {
                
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
