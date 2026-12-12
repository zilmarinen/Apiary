//
//  HasModelTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct HasModelTests {
    
    // MARK: Setter
    
    @Test
    func modelSetter() {
        
        let entity = ModelEntity()
        
        entity.clean()
        
        entity.model = ModelComponent(nil, true)
        
        #expect(entity.model.isHidden)
        
        #expect(entity.soilable.isDirty)
    }
    
    // MARK: Get
    
    @Test
    func modelGet() {
        
        let entity = ModelEntity()
        
        #expect(entity.get(component: ModelComponent.self)?.isHidden == false)
    }
}

@MainActor
final class ModelEntity: Entity, HasModel {
    
    init() {
        
        super.init()
        
        set(ModelComponent())
    }
    
    required init(from decoder: any Decoder) throws {
        
        try super.init(from: decoder)
    }
}
