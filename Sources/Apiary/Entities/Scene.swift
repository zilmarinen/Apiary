//
//  Scene.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

open class Scene: Entity {
    
    public let camera: Camera
    
    private var systems = SystemRegistry()
    
    override public init(_ lattice: Double = 1.0) {
        
        self.camera = .init(lattice)
        
        super.init(lattice)
        
        add(child: camera)
    }
    
    public required init(from decoder: any Decoder) throws {
        
        self.camera = .init()
        
        try super.init(from: decoder)
        
        camera.grid = grid
    }
}

public extension Scene {
    
    // MARK: Systems
    
    func get<T: System>(system type: T.Type) -> T? {
        
        systems.get(system: type)
    }
    
    func remove<T: System>(system type: T.Type) {
        
        systems.remove(system: type)
    }
    
    func set<T: System>(_ system: T) {
        
        systems.set(system)
    }
    
    func update() {
        
        for system in systems.registry.values {
            
            system.update(scene: self)
        }
    }
}
