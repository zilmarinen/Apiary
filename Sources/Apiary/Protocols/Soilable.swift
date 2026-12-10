//
//  Soilable.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public protocol Soilable: Entity {
    
    var soilable: SoilableComponent { get }
}

public extension Soilable {
    
    var soilable: SoilableComponent {
        
        get {
            
            guard let component = get(component: SoilableComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            set(newValue)
        }
    }
}

public extension Soilable {
    
    func becomeDirty() {
        
        guard !soilable.isDirty else { return }
        
        soilable.isDirty = true
    }
    
    func clean() {
        
        guard soilable.isDirty else { return }
        
        soilable.isDirty = false
    }
}
