//
//  Camera.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public class Camera: Entity, HasOrthographicCamera {
    
    override public init(_ lattice: Double = 1.0) {
        
        super.init(lattice)
        
        set(CameraComponent())
    }
    
    public required init(from decoder: any Decoder) throws {
        
        try super.init(from: decoder)
    }
}
