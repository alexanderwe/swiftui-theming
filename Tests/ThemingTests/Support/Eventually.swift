//
//  Eventually.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import Foundation

/// Waits until a condition is met, since UI frameworks apply changes asynchronously.
@MainActor
func eventually(_ condition: () -> Bool) async -> Bool {
    for _ in 0 ..< 150 {
        if condition() { return true }
        try? await Task.sleep(for: .milliseconds(20))
    }
    return condition()
}
