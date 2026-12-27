import Foundation
import Observation

/// Whether a day screen says every row's rhythm, kept at a file of its own under
/// `ApplicationSupport/DayByDay/`. Off until a person turns it on, in no copy, and left as it was
/// by a restore. `openspec/changes/quiet-the-rhythm/design.md` § *A switch of its own, in the
/// birthday switch's shape*.
@MainActor
@Observable
public final class RhythmSwitch {
    /// The place a rhythm switch keeps its state when it is not told another: none of the places
    /// this app keeps anything else at.
    public static var place: URL {
        let applicationSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return applicationSupport
            .appendingPathComponent("DayByDay", isDirectory: true)
            .appendingPathComponent("rhythm-switch.json")
    }

    private let statePlace: URL

    public private(set) var isOn: Bool

    /// Opens off where nothing has been kept at `place`, or what is there is not a switch of the
    /// form this app writes, a later one included. Writes nothing.
    public init(at place: URL = RhythmSwitch.place) {
        statePlace = place
        let kept = try? JSONDecoder().decode(StateDocument.self, from: Data(contentsOf: place))
        isOn = kept?.version == 1 && kept?.on == true
    }

    /// Turns the switch on and keeps it so. Already on, changes nothing at its place.
    public func turnOn() {
        guard !isOn else {
            return
        }
        isOn = true
        persist()
    }

    /// Turns the switch off and keeps it so. Already off, changes nothing at its place.
    public func turnOff() {
        guard isOn else {
            return
        }
        isOn = false
        persist()
    }

    /// What the state file holds, version 1.
    private struct StateDocument: Codable {
        var on: Bool
        var version: Int
    }

    private func persist() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys]
            let data = try encoder.encode(StateDocument(on: isOn, version: 1))
            try FileManager.default.createDirectory(
                at: statePlace.deletingLastPathComponent(), withIntermediateDirectories: true)
            try data.write(to: statePlace, options: .atomic)
        } catch {
            // Held for this run and not said, as `BirthdaySwitch` does.
        }
    }
}
