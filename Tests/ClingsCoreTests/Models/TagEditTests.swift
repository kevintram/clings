// TagEditTests.swift
// clings - A powerful CLI for Things 3
// SPDX-License-Identifier: GPL-3.0-or-later

import Testing
@testable import ClingsCore

@Suite("TagEdit")
struct TagEditTests {
    @Test func clearRemovesEverything() throws {
        #expect(try TagEdit.clear.apply(to: ["a", "b"]) == [])
    }

    @Test func removeKeepsOtherTagsInOrder() throws {
        #expect(try TagEdit.remove(["b"]).apply(to: ["a", "b", "c"]) == ["a", "c"])
        #expect(try TagEdit.remove(["a", "c"]).apply(to: ["a", "b", "c"]) == ["b"])
    }

    @Test func removeRejectsTagsTheTodoDoesNotHave() {
        #expect(throws: ThingsError.self) {
            try TagEdit.remove(["b", "typo"]).apply(to: ["a", "b"])
        }
        #expect(throws: ThingsError.self) {
            try TagEdit.remove(["a"]).apply(to: [])
        }
    }
}
