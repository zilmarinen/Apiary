//
//  SoilableComponentTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Testing

@MainActor
struct SoilableComponentTests {
    
    // MARK: ID
    
    @Test
    func soilableComponentID() {
        
        #expect(SoilableComponent.componentID == "soilable")
    }
    
    // MARK: Default
    
    @Test
    func soilableComponentDefault() {
        
        let component = SoilableComponent()
        
        #expect(component.isDirty == false)
    }
    
    // MARK: Init
    
    @Test
    func soilableComponentInit() {
        
        let component = SoilableComponent(true)
        
        #expect(component.isDirty)
    }
}
