//
//  TokenSlider.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI

/// Changes the value of a token.
struct TokenSlider: View {
    // MARK: - Properties
    let name: String
    /// Is nil as long as the token is not changed.
    @Binding var value: CGFloat?
    let defaultValue: CGFloat
    let range: ClosedRange<CGFloat>

    // MARK: - Body
    var body: some View {
        let currentValue = value ?? defaultValue

        #if os(tvOS)
        // There is no slider on tvOS.
        LabeledContent("\(name): \(Int(currentValue))") {
            HStack {
                Button("Less", systemImage: "minus") { value = max(currentValue - 4, range.lowerBound) }
                Button("More", systemImage: "plus") { value = min(currentValue + 4, range.upperBound) }
            }
            .labelStyle(.iconOnly)
        }
        #else
        VStack(alignment: .leading) {
            LabeledContent(name, value: Int(currentValue), format: .number)
            Slider(value: Binding { currentValue } set: { value = $0 }, in: range) {
                Text(name)
            }
            .labelsHidden()
        }
        #endif
    }
}
