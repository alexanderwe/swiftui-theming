//
//  Recorder.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import Observation

/// Records values while a view is updated.
final class Recorder<Value> {
    var values: [Value] = []
}

/// Updates all views that read its value.
@Observable
final class Counter {
    var value: Int = 0
}
