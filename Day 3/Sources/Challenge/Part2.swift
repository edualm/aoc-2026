//
//  Part2.swift
//  Day 3
//
//  Created by Eduardo Almeida on 03/12/2026.
//

struct Part2 {
    
    static func checkForSquare(in map: [[Character]], startX: Int, startY: Int, size: Int, rot: Int) -> Bool {
        guard
            map.indices.contains(startY),
            map[startY].indices.contains(startX + rot),
            map.indices.contains(startY + rot),
            map[startY + rot].indices.contains(startX + size),
            map.indices.contains(startY + size),
            map[startY + size].indices.contains(startX + size - rot),
            map.indices.contains(startY + size - rot),
            map[startY + size - rot].indices.contains(startX)
        else {
            return false
        }
        
        return map[startY][startX + rot] == "#"
            && map[startY + rot][startX + size] == "#"
            && map[startY + size][startX + size - rot] == "#"
            && map[startY + size - rot][startX] == "#"
    }
    
    static func checkForSquares(in map: [[Character]], startX: Int, startY: Int) -> Int {
        var sq = 0
        
        let maxSize = min(map.count - startY - 1, map[0].count - startX - 1)
        
        guard maxSize >= 1 else { return 0 }
        
        for i in 1...maxSize {
            for j in 0..<i {
                sq += checkForSquare(in: map, startX: startX, startY: startY, size: i, rot: j) ? 1 : 0
            }
        }
        
        return sq
    }
    
    static func checkForSquares(in map: [[Character]]) -> Int {
        var sq = 0
        
        for i in 0...(map.count) {
            for j in 0...(map.count) {
                sq += checkForSquares(in: map, startX: j, startY: i)
            }
        }
        
        return sq
    }
    
    static func run(_ map: [[Character]]) -> String? {
        return "\(checkForSquares(in: map))"
    }
}
