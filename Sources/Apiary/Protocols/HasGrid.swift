//
//  HasGrid.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public protocol HasGrid: Entity {
    
    var grid: GridComponent { get }
}

public extension HasGrid {
    
    var grid: GridComponent {
        
        get {
            
            guard let component = get(component: GridComponent.self) else {
                
                fatalError("Missing component for \(Self.self)")
            }
            
            return component
        }
        set {
            
            guard newValue.lattice != grid.lattice else { return }
            
            set(newValue)
            
            becomeDirty()
            
            for child in children {
                
                child.grid = newValue
            }
        }
    }
}
