// TagEdit.swift
// clings - A powerful CLI for Things 3
// SPDX-License-Identifier: GPL-3.0-or-later

import Foundation

/// A change to a todo's tag set. Things only lets clings replace the whole
/// set, so every edit resolves to the full list of tags to keep.
public enum TagEdit: Equatable, Sendable {
    case replace([String])
    case remove([String])
    case clear

    /// The tag set after this edit is applied to `current`.
    ///
    /// Removing a tag the todo doesn't have is an error, so a typo can't
    /// silently leave the tag in place.
    public func apply(to current: [String]) throws -> [String] {
        switch self {
        case .replace(let tags):
            return tags
        case .clear:
            return []
        case .remove(let names):
            let missing = names.filter { !current.contains($0) }
            guard missing.isEmpty else {
                let has = current.isEmpty ? "it has no tags" : "its tags are: \(current.joined(separator: ", "))"
                throw ThingsError.invalidState(
                    "Todo doesn't have tag(s): \(missing.joined(separator: ", ")); \(has)"
                )
            }
            return current.filter { !names.contains($0) }
        }
    }
}
