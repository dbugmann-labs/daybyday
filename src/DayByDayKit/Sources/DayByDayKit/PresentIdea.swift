import Foundation

/// A thing to give a person: a text, a link or both. See this change's `design.md` § *The seam*.
public struct PresentIdea: Hashable, Sendable {
    public let text: String?
    public let link: String?
    /// Whether it has been given. Every idea `init(text:link:)` makes is not.
    public let isGiven: Bool

    public init(text: String, link: String) throws(PresentIdeaRefusal) {
        let text = Blank.saysNothing(text) ? nil : Blank.trimmed(text)
        let link = Blank.saysNothing(link) ? nil : Blank.trimmed(link)
        if let link, !WebAddress.readsAsAWebAddress(link) {
            throw .linkIsNotAWebAddress
        }
        guard text != nil || link != nil else {
            throw .saysNothing
        }
        self.text = text
        self.link = link.map(WebAddress.kept)
        self.isGiven = false
    }

    private init(text: String?, link: String?, isGiven: Bool) {
        self.text = text
        self.link = link
        self.isGiven = isGiven
    }

    /// This idea, its text and link as they are, given or not as `isGiven` says.
    func marked(given isGiven: Bool) -> PresentIdea {
        PresentIdea(text: text, link: link, isGiven: isGiven)
    }

    public var opens: URL? { link.flatMap { URL(string: $0) } }
}

public enum PresentIdeaRefusal: Error, Equatable, Sendable {
    case saysNothing, linkIsNotAWebAddress, notKept
}
