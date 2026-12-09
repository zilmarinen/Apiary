//
//  HasOrthographicCamera.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public protocol HasOrthographicCamera: Entity {
    
    var camera: CameraComponent { get }
}

public extension HasOrthographicCamera {
    
    var camera: CameraComponent {
        
        get {
            
            guard let component = get(component: CameraComponent.self) else {
                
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
