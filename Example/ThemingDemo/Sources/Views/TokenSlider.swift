//
//  TokenSlider.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI

/// Changes the value of a token.
///
/// It does not change the theme itself. The view that uses it decides what happens with the value.
struct TokenSlider: View {
    // MARK: - Properties
    /// The name of the token.
    let name: String

    /// The changed value. Is nil as long as the token is not changed.
    @Binding var value: CGFloat?

    /// The value that is shown as long as the token is not changed, usually the one of the theme.
    let defaultValue: CGFloat

    /// The values that can be selected.
    let range: ClosedRange<CGFloat>

    // MARK: - Body
    var body: some View {
        let currentValue = value ?? defaultValue

        #if os(tvOS)
        // There is no slider on tvOS, the buttons change the value in steps of 4.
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
