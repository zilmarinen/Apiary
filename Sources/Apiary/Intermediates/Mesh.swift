//
//  Mesh.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

public struct Mesh: Codable {
    
    public let vertices: [Vertex]
    
    public init(_ vertices: [Vertex]) {
        
        self.vertices = vertices
    }
}

public extension Mesh {
    
    var vertexCount: Int {
        
        vertices.count
    }
    
    var isEmpty: Bool {
        
        vertices.isEmpty
    }
    
    var length: Int {
        
        vertexCount * MemoryLayout<Vertex>.stride
    }
}
