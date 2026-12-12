//
//  Support.swift
//
//  Created by Zack Brown on 12/12/2026.
//

@testable import Apiary

@MainActor
final class CallLog {
    
    var calls: [String] = []
}

@MainActor
struct RecordingSystem: System {
    
    let name: String
    let log: CallLog
    
    func update(scene _: Scene) {
        
        log.calls.append(name)
    }
}

@MainActor
struct AlphaSystem: System {
    
    let log: CallLog
    
    func update(scene _: Scene) {
        
        log.calls.append("alpha")
    }
}

@MainActor
struct BetaSystem: System {
    
    let log: CallLog
    
    func update(scene _: Scene) {
        
        log.calls.append("beta")
    }
}

@MainActor
struct TestComponent: @MainActor Component {
    
    static var componentID: String { "test_component" }
    
    let value: Int
    
    init(_ value: Int = 0) {
        
        self.value = value
    }
}
