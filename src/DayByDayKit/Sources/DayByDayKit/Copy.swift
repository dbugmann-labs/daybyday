import Foundation

/// What the record, the roster and the one-offs hold, read at the moment it is asked for — the
/// whole of a history and never part of one. See `openspec/specs/restore/spec.md` for the
/// behaviour contract and `openspec/changes/make-a-copy/design.md` § *A copy is the values, not
/// the files* for why this holds the three values the app reads rather than the three files as
/// they lie.
public struct Copy: Hashable, Sendable {
    public let moment: Moment
    public let history: History
    public let roster: Roster
    public let oneOffs: OneOffs
    public let birthdayTicks: BirthdayTicks
    public let happenings: Happenings
    /// Every present idea the present-idea place holds, given or not, against its contact.
    public let presentIdeas: [String: [PresentIdea]]

    /// Every meal the meal place holds, `nil` where the copy says nothing of meals — which only
    /// reading a copy written before copies held them makes.
    public let meals: Meals?

    public init(
        moment: Moment, history: History, roster: Roster, oneOffs: OneOffs,
        birthdayTicks: BirthdayTicks = BirthdayTicks(),
        happenings: Happenings = Happenings(),
        presentIdeas: [String: [PresentIdea]] = [:],
        meals: Meals? = Meals()
    ) {
        self.moment = moment
        self.history = history
        self.roster = roster
        self.oneOffs = oneOffs
        self.birthdayTicks = birthdayTicks
        self.happenings = happenings
        self.presentIdeas = presentIdeas
        self.meals = meals
    }

    /// Which of the seven places a copy could not be read from — named on a refused copy so a
    /// person is told which store to look at rather than merely that one could not be read.
    /// `openspec/changes/make-a-copy/design.md` § *The refusal is the screen's existing one, with
    /// one new cause*.
    public enum Store: Hashable, Sendable, CaseIterable {
        case record, roster, oneOffs, birthdayTicks, happenings, presentIdeas, meals
    }
}
