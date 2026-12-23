//
//  ThemingMacrosPlugin.swift
//  ThemingMacros
//
//  Created by Weiß, Alexander on 23.12.26.
//

import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct ThemingMacrosPlugin: CompilerPlugin {
    let providingMacros: [any Macro.Type] = [
        ThemeTokenGroupMacro.self,
        ThemeTokenMacro.self,
        ThemeEntryMacro.self,
    ]
}
