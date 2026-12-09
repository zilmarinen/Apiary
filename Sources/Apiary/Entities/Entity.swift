//
//  Entity.swift
//  Apiary
//
//  Created by Zack Brown on 09/12/2026.
//

import Foundation

@MainActor
open class Entity: @MainActor Codable, Hashable, Sendable {
    
    private enum CodingKeys: CodingKey {
            
        case children
        case id
    }
    
    public internal(set) weak var parent: Entity?
    public internal(set) var children: Set<Entity> = []
        
    public let id: UUID
        
    public init() {
        
        self.id = .init()
    }
    
    public required init(from decoder: any Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.children = try container.decode(Set<Entity>.self,
                                             forKey: .children)
        
        self.id = try container.decode(UUID.self,
                                       forKey: .id)
        
        for child in children {
            
            child.parent = self
        }
    }
    
    open func encode(to encoder: any Encoder) throws {
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(children,
                             forKey: .children)
        
        try container.encode(id,
                             forKey: .id)
    }
    
    open nonisolated func hash(into hasher: inout Hasher) {
        
        hasher.combine(id)
    }
}

public extension Entity {
    
    nonisolated static func == (lhs: Entity,
                                rhs: Entity) -> Bool {
        
        lhs.id == rhs.id
    }
}
