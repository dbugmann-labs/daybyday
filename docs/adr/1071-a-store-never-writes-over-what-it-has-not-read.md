# 1071. A store never writes over what it has not read

- Status: accepted — taken while the delta of `move-to-tabs` (#448) was written, on 2026-12-28, on the answers
  of its Story grill; this record is written by that Story and approved at its G4
- Date: 2026-12-28
- Deciders: Diego Bugmann
- Amended: 2026-12-30 — the meal store joins the ones with a single writer beside a restore, and a restore replaces
  every file its copy speaks of (`carry-meals-in-a-copy`, #459)

## Context

Each store reads its file when it is opened, holds it in memory and writes the whole file from memory at
every change. That was safe while only one screen could be used at a time: whatever opened a store had just
read it. With the tabs, the day screen and a page under Lists both stay open, each with a record store, a
roster store and a happening store of its own at the same three places. A tick on Day would be written away
by the next change made under Lists, without a word, and a deletion made there would be undone by the next
tick. Built with today's stores, that is what happened.

A record lost is what this product exists to prevent, and more second writers are coming: a week tab, and
anything that writes while another screen is open.

## Decision

**A store of the record, the roster or the happenings writes over its place only where it has read what stands
there.** It keeps the bytes it last read or wrote. Every change first reads the place and, where the bytes
differ, takes on what they say; the change is then made on that and written whole. The one function that writes
checks the same thing again, so a whole history or roster handed in is refused where the place has moved.

**What cannot be read is never written over.** The change is refused as one that could not be kept, and the
store goes on answering what it answered.

**Nothing at the place is no news.** The store keeps what it holds and writes it back with the change. The app
never takes one of these files away, so a missing file says that something else went wrong, and an empty
record is the wrong thing to make of it.

**The guard is in the store and not in the screens or the shell.** A screen has its stores catch up before it
judges a change, and is told when a person comes back to it, so that it answers and draws rightly. Neither is
what keeps a record from being lost: a screen that forgets both can be wrong about what it says, and no more.

## Consequences

- **Each change reads a file it used not to**, and forms it anew only where something else has written it.
  Reading and comparing the bytes costs well under the write that follows.
- **It holds within one process on one thread.** Reading and writing are one call on the main actor. A widget or
  another process writing these files would need a lock on the file as well.
- **The one-off, birthday, present-idea and meal stores have no guard.** Each has one writer beside a restore, and a
  restore is made on a sheet that covers both tabs, after which the day screen opens every place afresh
  and the Meals page is formed anew when it is next opened. A change that gives one of them a second writer
  owes it the same guard.
- **A restore replaces every file its copy speaks of on purpose**, whole or not at all (ADR-1056), from stores it has
  just read.

## Alternatives considered

- **One store for each place, shared by every screen.** Being shown opens the places afresh, and one screen may be
  keeping a place another cannot read. Every sentence about what a screen says when it cannot read would have to
  be written again, and a second object made by mistake would bring the loss back.
- **Read again when a tab is chosen.** It is right as long as the shell never forgets, and nothing would tell.
- **Write only what changed.** The files are whole documents by ADR-1017, and a log of changes
  is a new form to read, copy and restore.
- **Refuse any change where the place has moved.** Safe, and a person would be refused for having ticked a row.
