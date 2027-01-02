import DayByDayKit
import SwiftUI

/// The lines about a place that could not be read, held in one card: the record's and the
/// roster's cause, whatever `others` a screen has to say of places of its own, and the way out.
/// The day screen and the week screen both draw it. Words alone, offering nothing to act on
/// (`restore/spec.md`); the causes red, the way out grey, no colour of its own. The look-back's
/// radius; its fill would vanish here, on the plain `systemBackground` the controls stand on, so
/// the fill is the next step grey. The caller draws it only while a line in it applies.
struct StoreLines<Others: View>: View {
    let recordState: DayScreen.RecordState
    let rosterState: RosterState
    let saysACopyCanBeRestored: Bool
    @ViewBuilder var others: Others

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "exclamationmark.triangle")
                .font(.caption)
                .foregroundStyle(.red)
            VStack(alignment: .leading, spacing: 8) {
                switch recordState {
                case .kept:
                    EmptyView()
                case .unreadable:
                    Text("The record could not be read.")
                        .font(.caption)
                        .foregroundStyle(.red)
                case .writtenByALaterVersion:
                    Text("The record was written by a newer version of DayByDay and must not be deleted.")
                        .font(.caption)
                        .foregroundStyle(.red)
                }

                switch rosterState {
                case .kept:
                    EmptyView()
                case .notKept:
                    Text("The roster could not be read or could not be written.")
                        .font(.caption)
                        .foregroundStyle(.red)
                case .writtenByALaterVersion:
                    Text("The roster was written by a newer version of DayByDay and must not be deleted.")
                        .font(.caption)
                        .foregroundStyle(.red)
                }

                others

                // The one line pointing at the way out — `design.md` § *What the shell draws*: the
                // secondary grey, not the red the causes above take, so the way out does not read as a
                // third thing wrong.
                if saysACopyCanBeRestored {
                    Text("A copy can be restored from Settings")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(.secondarySystemBackground),
            in: RoundedRectangle(cornerRadius: 12))
    }
}

/// What is said of happenings that cannot be read, in the day screen's card and the week's.
struct HappeningStoreLine: View {
    let state: RosterState

    var body: some View {
        switch state {
        case .kept:
            EmptyView()
        case .notKept:
            Text("The happenings could not be read.")
                .font(.caption)
                .foregroundStyle(.red)
        case .writtenByALaterVersion:
            Text("The happenings were written by a newer version of DayByDay and must not be deleted.")
                .font(.caption)
                .foregroundStyle(.red)
        }
    }
}
