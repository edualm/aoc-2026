//
//  Challenge.swift
//  Challenge
//

import Foundation
import Utilities

public struct Challenge: RunnableChallenge {
    
    public let day: Int = 1
    
    let input: [[String]]
    
    public init(input: [[String]]) {
        self.input = input
    }
    
    public func idsAndAppearances() -> [Int: Int] {
        let fi = input.reduce([], +).compactMap(Int.init)
        
        var map: [Int: Int] = [:]
        
        fi.forEach {
            guard map[$0] != nil else {
                map[$0] = 1
                
                return
            }
            
            map[$0]! += 1
        }
        
        return map
    }
    
    public func part1() -> String? {
        let sorted = idsAndAppearances().sorted { $0.1 > $1.1 }
        
        return "\(sorted[0].key * sorted[1].key * sorted[2].key)"
    }

    public func part2() -> String? {
        let sorted = idsAndAppearances().sorted { $0.1 < $1.1 }
        
        return "\(sorted[0].key * sorted[1].key * sorted[2].key)"
    }
}
