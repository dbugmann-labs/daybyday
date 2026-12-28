import Foundation

@testable import DayByDayKit

func keepingDate(_ year: Int, _ month: Int, _ day: Int) -> CalendarDate {
    CalendarDate(year: year, month: month, day: day)!
}

/// Fresh places, each in a directory of its own so that one can be made unwritable alone.
struct KeepingPlaces {
    let record: URL
    let roster: URL
    let oneOffs: URL
    let copyPlace: URL
    let copyFolder: URL

    init() {
        let base = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        record = base.appendingPathComponent("record/record.json")
        roster = base.appendingPathComponent("roster/roster.json")
        oneOffs = base.appendingPathComponent("one-offs/one-offs.json")
        copyPlace = base.appendingPathComponent("copy/copy-place.json")
        copyFolder = base.appendingPathComponent("folder", isDirectory: true)
    }
}

/// Makes `place` impossible to write, leaving it readable, and answers the way back.
func makeKeepingPlaceUnwritable(_ place: URL) throws -> () -> Void {
    let directory = place.deletingLastPathComponent()
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    try FileManager.default.setAttributes([.posixPermissions: 0o500], ofItemAtPath: directory.path)
    return {
        try? FileManager.default.setAttributes(
            [.posixPermissions: 0o700], ofItemAtPath: directory.path)
    }
}

/// A commitment on a schedule of every `days` days, kept from the day it starts on.
func keepingEveryNDays(
    _ name: String, _ days: Int, from start: CalendarDate, kind: Commitment.Kind = .tick
) -> Commitment {
    Commitment(
        name: name, schedule: .everyNDays(DayInterval(days: days)!, from: start), keptFrom: start,
        kind: kind)!
}

/// "Contact lenses", every 14 days from Tuesday 25 August 2026: due on Tuesday 8 September.
func keepingLenses() -> Commitment {
    keepingEveryNDays("Contact lenses", 14, from: keepingDate(2026, 8, 25))
}

@MainActor
func keepingScreen(
    of commitments: [Commitment] = [], asOf today: CalendarDate, at places: KeepingPlaces,
    copyingTo copyPlace: CopyPlace? = nil
) -> DayScreen {
    DayScreen(
        startingFrom: commitments, asOf: today, keepingRecordAt: places.record,
        keepingRosterAt: places.roster, keepingOneOffsAt: places.oneOffs, copyingTo: copyPlace)
}

/// The words of every row `screen` holds once moved to `day`.
@MainActor
func keepingWords(_ screen: DayScreen, on day: CalendarDate) -> [String] {
    screen.showDay(day)
    return screen.dayView.rows.map(\.rhythmInWords)
}
