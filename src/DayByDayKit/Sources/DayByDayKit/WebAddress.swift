import Foundation

/// The one rule for a web address, for a present idea's link and a meal's.
enum WebAddress {
    /// Whether `link` holds no blank space and, after an optional http:// or https:// in any
    /// case, begins with a host: two or more parts joined by single dots, each one or more letters,
    /// digits or hyphens, the last letters alone and at least two long, followed by nothing or by
    /// "/", "?" or "#" and whatever comes after.
    static func readsAsAWebAddress(_ link: String) -> Bool {
        guard !link.contains(where: \.isWhitespace) else {
            return false
        }
        var rest = Substring(link)
        for scheme in ["https://", "http://"] where rest.lowercased().hasPrefix(scheme) {
            rest = rest.dropFirst(scheme.count)
            break
        }
        let host = rest.prefix { !"/?#".contains($0) }
        let parts = host.split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count >= 2 else {
            return false
        }
        let partsAreWords = parts.allSatisfy {
            !$0.isEmpty && $0.allSatisfy { $0.isLetter || $0.isWholeNumber || $0 == "-" }
        }
        guard partsAreWords, let last = parts.last else {
            return false
        }
        return last.count >= 2 && last.allSatisfy(\.isLetter)
    }

    /// `link` as it is kept: as typed where it names http or https in any case, otherwise with
    /// https:// in front.
    static func kept(_ link: String) -> String {
        let lowered = link.lowercased()
        return lowered.hasPrefix("http://") || lowered.hasPrefix("https://") ? link : "https://" + link
    }
}
