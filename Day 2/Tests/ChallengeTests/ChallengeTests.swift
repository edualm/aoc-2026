//
//  ChallengeTests.swift
//  ChallengeTests
//

import XCTest
import Utilities

@testable import Challenge

final class ChallengeTests: XCTestCase {
    
    func testPart1() throws {
        XCTAssertEqual(Challenge(input: [["roygbv"]]).part1(), "11")
        XCTAssertEqual(Challenge(input: [["vbgyor"]]).part1(), "30")
        XCTAssertEqual(Challenge(input: [["vvvvvv"]]).part1(), "35")
    }
    
    func testPart2() throws {
        XCTAssertEqual(Challenge(input: [["vrvbvg"]]).part2(), "33")
        XCTAssertEqual(Challenge(input: [["groovyyoyo"]]).part2(), "55")
        XCTAssertEqual(Challenge(input: [["roygbvroygbvroygbv"]]).part2(), "103")
    }
}
