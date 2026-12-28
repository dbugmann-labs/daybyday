import Foundation
import Testing

@testable import DayByDayKit

/// The three stores, each opened more than once at one place, or with something else writing
/// there. Every place is a fresh temporary one.
private let monday = keepingDate(2026, 8, 31)

private func daily(_ name: String) -> Commitment {
    Commitment(
        name: name,
        schedule: .weekdays([
            .monday, .tuesday, .wednesday, .thursday, .friday, .saturday, .sunday,
        ]), keptFrom: keepingDate(2026, 1, 1))!
}

private func dailyTick(_ commitment: Commitment) -> Tick {
    Tick(commitment, on: monday)!
}

private let unreadableBytes = Data("not what anything here is written as".utf8)

@Test("records kept through two record stores open at one place are both kept")
func recordsKeptThroughTwoRecordStoresOpenAtOnePlaceAreBothKept() throws {
    let place = KeepingPlaces().record
    let first = try RecordStore(at: place)
    let second = try RecordStore(at: place)
    let gym = daily("Gym")
    let run = daily("Run")

    try first.add(dailyTick(gym))
    try second.add(dailyTick(run))
    try first.remove(dailyTick(gym))

    let afterwards = try RecordStore(at: place).history
    #expect(!afterwards.holdsRecord(of: gym, on: monday))
    #expect(afterwards.holdsRecord(of: run, on: monday))
    #expect(first.history == afterwards)
}

@Test("a record store refuses a change where something else has written what it cannot read")
func aRecordStoreRefusesAChangeWhereSomethingElseHasWrittenWhatItCannotRead() throws {
    let place = KeepingPlaces().record
    let store = try RecordStore(at: place)
    let gym = daily("Gym")
    let run = daily("Run")
    try store.add(dailyTick(gym))
    try unreadableBytes.write(to: place)

    #expect(throws: RecordStoreError.cannotWrite(at: place)) { try store.add(dailyTick(run)) }

    #expect(try Data(contentsOf: place) == unreadableBytes)
    #expect(store.history.holdsRecord(of: gym, on: monday))
    #expect(!store.history.holdsRecord(of: run, on: monday))
}

@Test("a whole history handed to a record store is refused where its place holds what it has not read")
func aWholeHistoryHandedToARecordStoreIsRefusedWhereItsPlaceHoldsWhatItHasNotRead() throws {
    let place = KeepingPlaces().record
    let first = try RecordStore(at: place)
    let second = try RecordStore(at: place)
    try second.add(dailyTick(daily("Gym")))
    let written = try Data(contentsOf: place)

    #expect(throws: RecordStoreError.cannotWrite(at: place)) { try first.replace(with: History()) }

    #expect(try Data(contentsOf: place) == written)
}

@Test("a record store whose place has gone keeps the next change on the history it holds")
func aRecordStoreWhosePlaceHasGoneKeepsTheNextChangeOnTheHistoryItHolds() throws {
    let place = KeepingPlaces().record
    let store = try RecordStore(at: place)
    let gym = daily("Gym")
    let run = daily("Run")
    try store.add(dailyTick(gym))
    try FileManager.default.removeItem(at: place)

    try store.add(dailyTick(run))

    let afterwards = try RecordStore(at: place).history
    #expect(afterwards.holdsRecord(of: gym, on: monday))
    #expect(afterwards.holdsRecord(of: run, on: monday))
}

@Test("commitments taken on through two roster stores open at one place are both kept")
func commitmentsTakenOnThroughTwoRosterStoresOpenAtOnePlaceAreBothKept() throws {
    let place = KeepingPlaces().roster
    let first = try RosterStore(at: place)
    let second = try RosterStore(at: place)
    let gym = daily("Gym")

    #expect(try first.add(gym))
    #expect(try second.add(daily("Run")))
    #expect(try first.rename(gym, to: "Gym 🏋️"))

    let afterwards = try RosterStore(at: place).roster
    #expect(afterwards.commitments.map(\.name) == ["Gym 🏋️", "Run"])
    #expect(first.roster.commitments.map(\.name) == ["Gym 🏋️", "Run"])
    #expect(first.roster == afterwards)
}

@Test("a roster store refuses a change where something else has written what it cannot read")
func aRosterStoreRefusesAChangeWhereSomethingElseHasWrittenWhatItCannotRead() throws {
    let place = KeepingPlaces().roster
    let store = try RosterStore(at: place)
    #expect(try store.add(daily("Gym")))
    try unreadableBytes.write(to: place)

    #expect(throws: RosterStoreError.cannotWrite(at: place)) { try store.add(daily("Run")) }

    #expect(try Data(contentsOf: place) == unreadableBytes)
    #expect(store.roster.commitments.map(\.name) == ["Gym"])
}

@Test("a whole roster handed to a roster store is refused where its place holds what it has not read")
func aWholeRosterHandedToARosterStoreIsRefusedWhereItsPlaceHoldsWhatItHasNotRead() throws {
    let place = KeepingPlaces().roster
    let first = try RosterStore(at: place)
    let second = try RosterStore(at: place)
    #expect(try second.add(daily("Gym")))
    let written = try Data(contentsOf: place)

    #expect(throws: RosterStoreError.cannotWrite(at: place)) { try first.replace(with: Roster()) }

    #expect(try Data(contentsOf: place) == written)
}

@Test("a roster store whose place has gone keeps the next change on the roster it holds")
func aRosterStoreWhosePlaceHasGoneKeepsTheNextChangeOnTheRosterItHolds() throws {
    let place = KeepingPlaces().roster
    let store = try RosterStore(at: place)
    #expect(try store.add(daily("Gym")))
    try FileManager.default.removeItem(at: place)

    #expect(try store.add(daily("Run")))

    #expect(try RosterStore(at: place).roster.commitments.map(\.name) == ["Gym", "Run"])
}

private func named(_ name: String) -> Happening {
    Happening(name: name)!
}

@Test("an occurrence and a happening kept through two happening stores open at one place are both kept")
func anOccurrenceAndAHappeningKeptThroughTwoHappeningStoresOpenAtOnePlaceAreBothKept() throws {
    let place = KeepingPlaces().record
    let first = try HappeningStore(at: place)
    let headache = named("Kopfweh")
    #expect(try first.add(headache))
    let second = try HappeningStore(at: place)
    let occurrence = Occurrence(of: headache, on: monday, at: nil, saying: nil)

    #expect(try second.note(occurrence))
    #expect(try first.add(named("Augenmigräne")))

    let afterwards = try HappeningStore(at: place).happenings
    #expect(afterwards.all.map(\.name) == ["Kopfweh", "Augenmigräne"])
    #expect(afterwards.occurrences == [occurrence])
    #expect(first.happenings == afterwards)
}

@Test("a happening store refuses a change where something else has written what it cannot read")
func aHappeningStoreRefusesAChangeWhereSomethingElseHasWrittenWhatItCannotRead() throws {
    let place = KeepingPlaces().record
    let store = try HappeningStore(at: place)
    #expect(try store.add(named("Kopfweh")))
    try unreadableBytes.write(to: place)

    #expect(throws: HappeningStoreError.cannotWrite(at: place)) {
        try store.add(named("Augenmigräne"))
    }

    #expect(try Data(contentsOf: place) == unreadableBytes)
    #expect(store.happenings.all.map(\.name) == ["Kopfweh"])
}

@Test("a happening store whose place has gone keeps the next change on what it holds")
func aHappeningStoreWhosePlaceHasGoneKeepsTheNextChangeOnWhatItHolds() throws {
    let place = KeepingPlaces().record
    let store = try HappeningStore(at: place)
    #expect(try store.add(named("Kopfweh")))
    try FileManager.default.removeItem(at: place)

    #expect(try store.add(named("Augenmigräne")))

    #expect(
        try HappeningStore(at: place).happenings.all.map(\.name) == ["Kopfweh", "Augenmigräne"])
}
