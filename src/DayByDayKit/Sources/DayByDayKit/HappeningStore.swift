import Foundation

/// Happenings kept at a place, across the app being closed and opened again. See
/// `openspec/changes/add-happening/design.md` § *The seam*; it is `OneOffStore`'s shape.
///
/// More than one may be open at one place. A store writes over what stands there only where it has
/// read it: every change starts from what the place holds, read again where something else has
/// written since, and what cannot be read is never written over. ADR-1071.
public final class HappeningStore {
    private let place: URL

    /// The bytes this store last read at `place` or wrote there, `nil` where nothing stood there.
    private var bytes: Data?

    /// Opens the happening store kept at `place`, reading what is there. A place where nothing
    /// has been kept opens holding nothing; a place holding something that cannot be read throws.
    public init(at place: URL) throws {
        self.place = place

        guard FileManager.default.fileExists(atPath: place.path) else {
            self.happenings = Happenings()
            return
        }

        let data = try Data(contentsOf: place)
        self.happenings = try Self.read(data, at: place)
        self.bytes = data
    }

    /// The happenings `data`, standing at `place`, is written as.
    private static func read(_ data: Data, at place: URL) throws -> Happenings {
        guard let envelope = try? JSONDecoder().decode(HappeningDocumentEnvelope.self, from: data)
        else {
            throw HappeningStoreError.notAStore(at: place)
        }
        guard envelope.version <= HappeningDocument.currentVersion else {
            throw HappeningStoreError.laterForm(at: place, version: envelope.version)
        }
        guard (1...HappeningDocument.currentVersion).contains(envelope.version) else {
            throw HappeningStoreError.notAStore(at: place)
        }
        guard let document = try? JSONDecoder().decode(HappeningDocument.self, from: data),
            let happenings = Self.formed(from: document)
        else {
            throw HappeningStoreError.notAStore(at: place)
        }

        return happenings
    }

    /// Takes on what stands at `place` where something else has written there since this store
    /// last read or wrote it, and answers what it then holds. Nothing there is no news: the store
    /// goes on holding what it holds. Throws `.cannotWrite`, holding what it held, where what is
    /// there cannot be read as happenings, since it is never to be written over. ADR-1071.
    @discardableResult
    func caughtUp() throws -> Happenings {
        do {
            guard let data = try standing(), data != bytes else {
                return happenings
            }
            happenings = try Self.read(data, at: place)
            bytes = data
            return happenings
        } catch {
            throw HappeningStoreError.cannotWrite(at: place)
        }
    }

    /// What stands at `place` now, `nil` where nothing does.
    private func standing() throws -> Data? {
        guard FileManager.default.fileExists(atPath: place.path) else {
            return nil
        }
        return try Data(contentsOf: place)
    }

    /// Forms the happenings `document` holds — `nil` where they fail to form. The one place
    /// `init(at:)` and a copy's reading both read a decoded document into this store's own shape.
    static func formed(from document: HappeningDocument) -> Happenings? {
        guard document.version >= 1 else {
            return nil
        }
        return document.formHappenings()
    }

    /// Exactly what is kept at `place`.
    public private(set) var happenings: Happenings

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.add` refuses.
    @discardableResult
    public func add(_ happening: Happening) throws -> Bool {
        var next = try caughtUp()
        guard next.add(happening) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.rename` refuses.
    @discardableResult
    public func rename(_ happening: Happening, to name: String) throws -> Bool {
        var next = try caughtUp()
        guard next.rename(happening, to: name) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.note` refuses.
    @discardableResult
    public func note(_ occurrence: Occurrence) throws -> Bool {
        var next = try caughtUp()
        guard next.note(occurrence) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.change` refuses.
    @discardableResult
    public func change(
        _ occurrence: Occurrence, to time: TimeOfDay?, saying note: String?
    ) throws -> Bool {
        var next = try caughtUp()
        guard next.change(occurrence, to: time, saying: note) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.takeBack` refuses.
    @discardableResult
    public func takeBack(_ occurrence: Occurrence) throws -> Bool {
        var next = try caughtUp()
        guard next.takeBack(occurrence) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.stop` refuses.
    @discardableResult
    public func stop(_ happening: Happening) throws -> Bool {
        var next = try caughtUp()
        guard next.stop(happening) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.resume` refuses.
    @discardableResult
    public func resume(_ happening: Happening) throws -> Bool {
        var next = try caughtUp()
        guard next.resume(happening) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Kept at `place` before this returns. `false`, without throwing and without writing, where
    /// `Happenings.delete` refuses.
    @discardableResult
    public func delete(_ happening: Happening) throws -> Bool {
        var next = try caughtUp()
        guard next.delete(happening) else {
            return false
        }
        try write(next)

        happenings = next
        return true
    }

    /// Writes `next` as the whole document, `.sortedKeys` so a keyed container's keys do not
    /// follow Foundation's per-process hash order, on top of `Happenings`' own order. The one
    /// write, and it refuses where the place holds anything this store has not read: ADR-1071.
    private func write(_ next: Happenings) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let data = try encoder.encode(HappeningDocument(next))

        do {
            try FileManager.default.createDirectory(
                at: place.deletingLastPathComponent(), withIntermediateDirectories: true)
            if let standing = try standing(), standing != bytes {
                throw HappeningStoreError.cannotWrite(at: place)
            }
            try data.write(to: place, options: .atomic)
            bytes = data
        } catch {
            throw HappeningStoreError.cannotWrite(at: place)
        }
    }
}

public enum HappeningStoreError: Error, Equatable, Sendable {
    /// What is at `place` is not a store this app can read, or holds what could not be a happening.
    case notAStore(at: URL)
    /// A store in a form later than this app writes; `version` is the form found.
    case laterForm(at: URL, version: Int)
    /// The change could not be kept at `place`; nothing was held.
    case cannotWrite(at: URL)
}
