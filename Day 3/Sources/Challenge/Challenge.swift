//
//  Challenge.swift
//  Challenge
//

import Foundation
import Utilities

public struct Challenge: RunnableChallenge {
    
    public let day: Int = 3
    
    let input: [[String]]
    
    public init(input: [[String]]) {
        self.input = input
    }
    
    public func part1() -> String? {
        let map = input.map { $0.map { Array.init($0) }.flatMap { $0 } }
        
        return Part1.run(map)
    }

    public func part2() -> String? {
        let map = input.map { $0.map { Array.init($0) }.flatMap { $0 } }
        
        return Part2.run(map)
    }
}
