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
