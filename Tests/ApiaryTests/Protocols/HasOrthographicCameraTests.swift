//
//  HasOrthographicCameraTests.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary
import Deltille
import Euclid
import simd
import Testing

@MainActor
struct HasOrthographicCameraTests {
    
    private let precision = 0.0001
    
    // MARK: Bounds
    
    @Test
    func bounds() {
        
        let camera = Camera()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        camera.transform = TransformComponent(.init(1.0, 0.0, 2.0))
        
        let bounds = camera.bounds
        
        #expect(bounds.min.x.isEqual(to: -4.0, withPrecision: precision))
        
        #expect(bounds.min.y.isEqual(to: 0.1, withPrecision: precision))
        
        #expect(bounds.min.z.isEqual(to: -1.0, withPrecision: precision))
        
        #expect(bounds.max.x.isEqual(to: 6.0, withPrecision: precision))
        
        #expect(bounds.max.y.isEqual(to: 100.0, withPrecision: precision))
        
        #expect(bounds.max.z.isEqual(to: 5.0, withPrecision: precision))
    }
    
    @Test
    func boundsScaleWithLattice() {
        
        let camera = Camera(2.0)
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        let bounds = camera.bounds
        
        #expect(bounds.min.x.isEqual(to: -2.5, withPrecision: precision))
        
        #expect(bounds.max.x.isEqual(to: 2.5, withPrecision: precision))
        
        #expect(bounds.min.z.isEqual(to: -1.5, withPrecision: precision))
        
        #expect(bounds.max.z.isEqual(to: 1.5, withPrecision: precision))
    }
    
    // MARK: Projection
    
    @Test
    func projection() {
        
        let camera = Camera()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        let projection = camera.projection
        
        #expect(Double(projection.columns.0.x).isEqual(to: 0.2, withPrecision: precision))
        
        #expect(Double(projection.columns.1.y).isEqual(to: 1.0 / 3.0, withPrecision: precision))
        
        #expect(Double(projection.columns.2.z).isEqual(to: 1.0 / (0.1 - 100.0), withPrecision: precision))
        
        #expect(Double(projection.columns.3.z).isEqual(to: 0.1 / (0.1 - 100.0), withPrecision: precision))
    }
    
    // MARK: View
    
    @Test
    func viewMapsEyeToOrigin() {
        
        let camera = Camera()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        camera.transform = TransformComponent(.init(1.0, 0.0, 2.0))
        
        let eye: simd_float3 = .init(1.0, 100.0 - 0.1, 2.0)
        
        let projected = camera.view * simd_float4(eye, 1.0)
        
        #expect(Double(projected.x).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(projected.y).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(projected.z).isEqual(to: 0.0, withPrecision: precision))
    }
    
    @Test
    func viewPointInFrontOfEye() {
        
        let camera = Camera()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        // The eye is at (0, far - near, 0); a point one unit toward the
        // target projects to -1 on the view z axis.
        let point: simd_float3 = .init(0.0, 100.0 - 0.1 - 1.0, 0.0)
        
        let projected = camera.view * simd_float4(point, 1.0)
        
        #expect(Double(projected.z).isEqual(to: -1.0, withPrecision: precision))
    }
    
    @Test
    func viewPointRightOfEye() {
        
        let camera = Camera()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        // The eye is at (0, far - near, 0); a point one unit to the right
        // projects to 1 on the view x axis.
        let point: simd_float3 = .init(1.0, 100.0 - 0.1, 0.0)
        
        let projected = camera.view * simd_float4(point, 1.0)
        
        #expect(Double(projected.x).isEqual(to: 1.0, withPrecision: precision))
    }
    
    // MARK: View Projection
    
    @Test
    func viewProjectionOfEye() {
        
        let camera = Camera()
        
        camera.ortho = CameraComponent(.init(10.0, 6.0), 0.1, 100.0)
        
        camera.transform = TransformComponent(.init(1.0, 0.0, 2.0))
        
        let eye: simd_float3 = .init(1.0, 100.0 - 0.1, 2.0)
        
        let projected = camera.viewProjection * simd_float4(eye, 1.0)
        
        #expect(Double(projected.x).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(projected.y).isEqual(to: 0.0, withPrecision: precision))
        
        #expect(Double(projected.z).isEqual(to: 0.1 / (0.1 - 100.0), withPrecision: precision))
    }
    
    // MARK: Region
    
    @Test
    func region() {
        
        let camera = Camera()
        
        camera.transform = TransformComponent(.zero)
        
        let origin = Triangle(Vector.zero, 1.0)
        
        #expect(camera.region == origin.transpose(.tile, .region))
    }
    
    @Test
    func regionAtLattice() {
        
        let camera = Camera(2.0)
        
        camera.transform = TransformComponent(.zero)
        
        let origin = Triangle(Vector.zero, 2.0)
        
        #expect(camera.region == origin.transpose(.tile, .region))
    }
}
