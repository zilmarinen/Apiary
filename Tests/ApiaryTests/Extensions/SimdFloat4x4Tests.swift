//
//  SimdFloat4x4Tests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import simd
import Testing

@MainActor
struct SimdFloat4x4Tests {
    
    private let precision = 0.0001
    
    // MARK: lookAt
    
    @Test
    func lookAtMapsEyeToOrigin() {
        
        let eye: simd_float3 = .init(1.0, 2.0, 3.0)
        let target: simd_float3 = .init(1.0, 0.0, 3.0)
        let up: simd_float3 = .init(0.0, 0.0, -1.0)
        
        let matrix = simd_float4x4(lookAt: eye,
                                   target: target,
                                   up: up)
        
        let projected = matrix * simd_float4(eye, 1.0)
        
        #expect(Double(projected.x).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(projected.y).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(projected.z).isEqual(to: 0.0, withPrecision: precision))
    }
    
    @Test
    func lookAtIsOrthonormal() {
        
        let eye: simd_float3 = .init(1.0, 2.0, 3.0)
        let target: simd_float3 = .init(1.0, 0.0, 3.0)
        let up: simd_float3 = .init(0.0, 0.0, -1.0)
        
        let matrix = simd_float4x4(lookAt: eye,
                                   target: target,
                                   up: up)
        
        let s = matrix.columns.0
        let u = matrix.columns.1
        let f = matrix.columns.2
        
        #expect(Double(length(SIMD3(s.x, s.y, s.z))).isEqual(to: 1.0, withPrecision: precision))
        
        #expect(Double(length(SIMD3(u.x, u.y, u.z))).isEqual(to: 1.0, withPrecision: precision))
        
        #expect(Double(length(SIMD3(f.x, f.y, f.z))).isEqual(to: 1.0, withPrecision: precision))
        
        #expect(Double(dot(SIMD3(s.x, s.y, s.z), SIMD3(u.x, u.y, u.z))).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(dot(SIMD3(s.x, s.y, s.z), SIMD3(f.x, f.y, f.z))).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(dot(SIMD3(u.x, u.y, u.z), SIMD3(f.x, f.y, f.z))).isEqual(to: 0.0, withPrecision: precision))
    }
    
    // MARK: ortho
    
    @Test
    func orthoProjection() {
        
        let matrix = simd_float4x4(ortho: .init(10.0, 6.0),
                                   near: 0.1,
                                   far: 100.0,
                                   lattice: 1.0)
        
        #expect(Double(matrix.columns.0.x).isEqual(to: 0.2, withPrecision: precision))
        
        #expect(Double(matrix.columns.1.y).isEqual(to: 1.0 / 3.0, withPrecision: precision))
        
        #expect(Double(matrix.columns.2.z).isEqual(to: 1.0 / (0.1 - 100.0), withPrecision: precision))
        
        #expect(Double(matrix.columns.3.x).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(matrix.columns.3.y).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(matrix.columns.3.z).isEqual(to: 0.1 / (0.1 - 100.0), withPrecision: precision))
        
        #expect(Double(matrix.columns.3.w).isEqual(to: 1.0, withPrecision: precision))
    }
    
    @Test
    func orthoScalesWithLattice() {
        
        let matrix = simd_float4x4(ortho: .init(10.0, 6.0),
                                   near: 0.1,
                                   far: 100.0,
                                   lattice: 2.0)
        
        #expect(Double(matrix.columns.0.x).isEqual(to: 0.4, withPrecision: precision))
        
        #expect(Double(matrix.columns.1.y).isEqual(to: 2.0 / 3.0, withPrecision: precision))
    }
    
    // MARK: Translation
    
    @Test
    func translationSetter() {
        
        var matrix = matrix_identity_float4x4
        
        let translation: SIMD3<Float> = .init(1.0, 2.0, 3.0)
        
        matrix.translation = translation
        
        #expect(matrix.columns.3 == SIMD4<Float>(1.0, 2.0, 3.0, 1.0))
    }
    
    @Test
    func translationGetter() {
        
        var matrix = matrix_identity_float4x4
        
        matrix.translation = .init(1.0, 2.0, 3.0)
        
        #expect(matrix.translation == SIMD3<Float>(1.0, 2.0, 3.0))
    }
}
