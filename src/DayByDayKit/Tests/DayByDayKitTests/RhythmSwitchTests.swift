import Foundation
import Testing

@testable import DayByDayKit

/// A fresh temporary place of its own for a rhythm switch to keep its own state at.
private func freshSwitchPlace() -> URL {
    FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString, isDirectory: true)
        .appendingPathComponent("rhythm-switch.json")
}

@MainActor
@Test("a rhythm switch opened where nothing has been kept is off")
func aRhythmSwitchOpenedWhereNothingHasBeenKeptIsOff() {
    let place = freshSwitchPlace()

    let switchUnderTest = RhythmSwitch(at: place)

    #expect(switchUnderTest.isOn == false)
    #expect(!FileManager.default.fileExists(atPath: place.path))
    let others = [
        DayScreen.recordPlace, DayScreen.rosterPlace, DayScreen.oneOffPlace,
        DayScreen.birthdayPlace, DayScreen.happeningPlace, BirthdaysScreen.presentIdeaPlace,
        BirthdaySwitch.place, CopyPlace.place,
    ]
    #expect(!others.contains(RhythmSwitch.place))
}

@MainActor
@Test("a rhythm switch opened again is on or off as it was left")
func aRhythmSwitchOpenedAgainIsOnOrOffAsItWasLeft() {
    let place = freshSwitchPlace()
    let first = RhythmSwitch(at: place)
    first.turnOn()

    #expect(RhythmSwitch(at: place).isOn == true)

    first.turnOff()

    #expect(RhythmSwitch(at: place).isOn == false)
}

private func write(_ bytes: Data, at place: URL) throws {
    try FileManager.default.createDirectory(
        at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
    try bytes.write(to: place)
}

private let notASwitch = Data("not what a rhythm switch writes".utf8)

@MainActor
@Test("a rhythm switch opened where what is kept cannot be read is off, and leaves it as it was")
func aRhythmSwitchOpenedWhereWhatIsKeptCannotBeReadIsOffAndLeavesItAsItWas() throws {
    let garbagePlace = freshSwitchPlace()
    try write(notASwitch, at: garbagePlace)

    let garbage = RhythmSwitch(at: garbagePlace)

    #expect(garbage.isOn == false)
    #expect(try Data(contentsOf: garbagePlace) == notASwitch)

    let laterFormPlace = freshSwitchPlace()
    let laterForm = Data("{\"on\":true,\"version\":2}".utf8)
    try write(laterForm, at: laterFormPlace)

    #expect(RhythmSwitch(at: laterFormPlace).isOn == false)
    #expect(try Data(contentsOf: laterFormPlace) == laterForm)

    garbage.turnOn()

    #expect(garbage.isOn == true)
    #expect(RhythmSwitch(at: garbagePlace).isOn == true)
}

@MainActor
@Test("a rhythm switch turned the way it already is changes nothing at its place")
func aRhythmSwitchTurnedTheWayItAlreadyIsChangesNothingAtItsPlace() throws {
    let garbagePlace = freshSwitchPlace()
    try write(notASwitch, at: garbagePlace)
    let garbage = RhythmSwitch(at: garbagePlace)

    garbage.turnOff()

    #expect(garbage.isOn == false)
    #expect(try Data(contentsOf: garbagePlace) == notASwitch)

    let emptyPlace = freshSwitchPlace()
    RhythmSwitch(at: emptyPlace).turnOff()

    #expect(!FileManager.default.fileExists(atPath: emptyPlace.path))

    let onPlace = freshSwitchPlace()
    let on = RhythmSwitch(at: onPlace)
    on.turnOn()
    let turnedOn = try Data(contentsOf: onPlace)
    // A second write of the same bytes would show only as a new file: `.atomic` renames one in.
    let fileNumber = {
        try FileManager.default.attributesOfItem(atPath: onPlace.path)[.systemFileNumber] as? Int
    }
    let written = try fileNumber()

    on.turnOn()

    #expect(on.isOn == true)
    #expect(try Data(contentsOf: onPlace) == turnedOn)
    #expect(try fileNumber() == written)
}

@MainActor
@Test("a rhythm switch whose place cannot be written is still turned for as long as it is open")
func aRhythmSwitchWhosePlaceCannotBeWrittenIsStillTurnedForAsLongAsItIsOpen() throws {
    let ordinaryFile = freshSwitchPlace()
    try write(Data("an ordinary file".utf8), at: ordinaryFile)
    let place = ordinaryFile.appendingPathComponent("rhythm-switch.json")
    let switchUnderTest = RhythmSwitch(at: place)

    switchUnderTest.turnOn()
    #expect(switchUnderTest.isOn == true)
    switchUnderTest.turnOff()
    #expect(switchUnderTest.isOn == false)
    switchUnderTest.turnOn()
    #expect(switchUnderTest.isOn == true)

    #expect(RhythmSwitch(at: place).isOn == false)
}

private let allWeekdays: Schedule = .weekdays([
    .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
])

@MainActor
@Test("a restore confirmed leaves the rhythm switch as it was before the restore")
func aRestoreConfirmedLeavesTheRhythmSwitchAsItWasBeforeTheRestore() throws {
    let keptFrom = CalendarDate(year: 2026, month: 1, day: 1)!
    let monday = CalendarDate(year: 2026, month: 8, day: 31)!
    let gym = Commitment(name: "Gym", schedule: allWeekdays, keptFrom: keptFrom)!

    let switchPlace = freshSwitchPlace()
    let switchUnderTest = RhythmSwitch(at: switchPlace)
    switchUnderTest.turnOn()

    let directory = switchPlace.deletingLastPathComponent()
    let rosterPlace = directory.appendingPathComponent("roster.json")
    try RosterStore(at: rosterPlace).add(gym)
    let screen = CommitmentsScreen(
        asOf: monday, keepingRosterAt: rosterPlace,
        keepingRecordAt: directory.appendingPathComponent("record.json"),
        keepingOneOffsAt: directory.appendingPathComponent("one-offs.json"))
    let moment = Moment(on: monday, hour: 14, minute: 32)!
    func copyIntoItsOwnDirectory() throws -> URL {
        let result = screen.makeACopy(
            asOf: moment,
            writingInto: freshSwitchPlace().deletingLastPathComponent())
        return try result.get()
    }

    let first = try copyIntoItsOwnDirectory()
    switchUnderTest.turnOff()
    let second = try copyIntoItsOwnDirectory()

    #expect(try Data(contentsOf: first) == Data(contentsOf: second))

    #expect(screen.askToRestore(from: first) == nil)
    #expect(screen.confirmRestoring() == nil)

    #expect(RhythmSwitch(at: switchPlace).isOn == false)

    switchUnderTest.turnOn()

    #expect(screen.askToRestore(from: first) == nil)
    #expect(screen.confirmRestoring() == nil)

    #expect(RhythmSwitch(at: switchPlace).isOn == true)
}
