# Daymark

Daymark is an Android-first personal organizer built with Flutter and Dart.

## App flow

```mermaid
flowchart TD
    Launch["Launch Daymark"] --> Home["Home"]
    Home --> Notes["Notes and lists"]
    Home --> Calendar["Calendar"]
    Home --> Daily["Daily"]
    Home --> Journal["Journal"]
    Home --> Goals["Goals"]
    Home --> Focus["Focus"]
    Home --> Settings["Settings"]

    Notes --> NoteEditor["Write a note, make a list, or add a drawing"]
    Journal --> JournalEditor["Read or write a dated entry"]
    Daily --> Completion["Check off today's activities"]
    Goals --> GoalProgress["Track checklist or linked Daily progress"]
    Focus --> Timer["Start, pause, or resume the timer"]
    Timer --> History["Session history and statistics"]
    History --> Session["Open a recorded session"]
    Calendar --> Day["Select a date and expand a feature group"]
    Day --> NoteEditor
    Day --> JournalEditor
    Day --> GoalProgress
    Day --> Session

    Completion -. "Updates linked goals" .-> GoalProgress
    Completion -. "Appears on its date" .-> Day
    History -. "Sessions appear on their dates" .-> Day
    Settings --> Appearance["Choose interface style and color palette"]
    Settings --> Nav["Choose and reorder up to four bottom-bar shortcuts"]
    Settings --> FocusSettings["Configure Focus sessions and breaks"]
    Settings --> Language["Choose Spanish or English"]
    Nav -. "Home stays first" .-> Home
```

Home cards open every feature. The default bottom bar shows Home, Notes,
Calendar, Daily, and Journal. Goals and Focus can also be pinned from
**Settings → Navigation**.

## Stack and architecture

- Flutter and Dart, optimized for Android-first use.
- Official Material widgets are provided by the `material_ui` package.
- MVVM with `Provider` and `ChangeNotifier`.
- Views handle presentation and interaction; ViewModels handle presentation
  state and actions.
- Repositories isolate local persistence from the domain and UI.
- Drift over SQLite provides durable, offline-first local storage.
- Business rules remain independent of Flutter widgets and remote services.

Firebase, Firestore, authentication, synchronization, and remote databases are
explicitly outside the approved scope at this stage.

## Current functionality

Daymark brings together notes and lists, recurring Daily activities, a private
Journal, Calendar, Goals, and Focus.

### Sticky Notes

- Use plain text, a checklist with saved check marks, or a numbered list.
- Note cards and the Classic editor use a soft tint of the current palette.
- Create notes containing at least one non-whitespace character.
- Optionally add a title and subtitle; every note records its localized creation date.
- View saved notes and an explicit empty state.
- Open a separate note editor from the notes list instead of mixing creation
  controls with browsing.
- Filter notes by text across title, subtitle, and content, or by a creation-date range.
- Date filtering is limited to today and earlier.
- Notes with drawings show a localized drawing icon instead of a drawing preview.
- Create or edit a freehand drawing in a separate dialog. Saving the drawing shows
  a preview in the note editor, and saving the note persists drawing changes locally.
- Keep notes available after closing and reopening the app.
- Create and view notes without an Internet connection.
- Show validation and persistence error feedback without reporting false success.

### Daily activities

- Create, edit, and delete recurring activities stored locally with Drift/SQLite.
- Choose `Anytime` or a specific local wall-clock time.
- Select and persist an activity icon from the built-in Daily icon catalog.
- Mark activities complete or incomplete for the current local calendar date.
- Preserve completion history across dates without duplicating recurring activities.
- Enable optional local notifications for specific-time activities.
- Request notification permission only when the user enables reminders; notification
  failures do not block local activity CRUD or completion tracking.
- Use responsive activity cards and a scrollable, localized create/edit dialog with
  icon selection, schedule controls, reminder settings, and delete confirmation.
- Support Daily UI strings in Spanish and English across the existing theme styles and
  color palettes.

Daily remains offline-first. Authentication, Firebase, Firestore, remote databases,
cloud synchronization, weekly/custom recurrence, snoozing, and remote notifications
are not part of the current scope. Operating-system alarm restrictions may delay or
prevent local notifications; Android build and emulator verification is performed by
the implementation owner.

### Personal Journal

- Open Journal from the Home launcher or bottom navigation.
- Browse entries in reverse chronological order with localized month grouping.
- Keep multiple entries on the same date.
- Create entries with optional titles, text, dates, and drawings.
- Create and edit drawings in a separate dialog using the shared `core/drawing`
  canvas and serialization. Saving the drawing shows a preview in the entry editor.
- Show a localized drawing icon in the journal index instead of a drawing preview;
  the complete drawing remains available in the reading view.
- Read entries in a dedicated view and edit them without losing the updated
  content when returning to reading mode.
- Remove drawings explicitly while editing an entry.
- Delete entries after confirmation; associated drawing data is removed locally.
- Protect unsaved editor changes with a discard confirmation.
- Show localized loading, validation, save, load, and delete feedback.
- Persist journal entries and drawings in the local Drift/SQLite database.
- Support English and Spanish and the existing appearance styles and palettes.

Personal Journal remains entirely offline. Cloud synchronization, accounts,
sharing, exporting, rich text, audio, and AI assistance are outside the current
scope. The complete feature specification is documented in
[specs/005-personal-journal/spec.md](specs/005-personal-journal/spec.md).

### Calendar

- Browse months or switch to a twelve-month overview. Use Today to return to the
  current date.
- Filter monthly and annual indicators by type. Each day groups dated notes,
  Journal entries, goal deadlines, completed Daily activities, and Focus sessions.
- Create notes for any supported day and change or remove their optional dates.
- Notes created from Notes and lists default to today. Open Undated notes in
  Calendar to find notes without a calendar date.
- Write Journal entries for today or earlier and open existing content directly
  from Calendar.
- Existing notes remain available in Sticky Notes. Their creation timestamps
  are preserved separately from their optional Calendar dates.

See the [Calendar specification](specs/007-calendar/spec.md).

### Goals

- Create personal goals by checklist or by number of Daily completions. Filter
  the list by status and check off personal steps from the list or detail screen.
- Set an optional deadline. Calendar shows dated goals and opens their details.
  An overdue goal remains active until its progress reaches 100%.
- From the goal editor, link one existing Daily activity for a counter, or
  several Daily activities as separate checklist items. Each checked day adds
  one to the counter or marks the corresponding checklist item. Unchecking
  removes that day's contribution.
- Goals and navigation preferences are stored locally.

See the [Goals and customizable navigation specification](specs/008-goals/spec.md).

### Focus

- Run a concentration timer with configurable short and long breaks. Defaults
  are 25, 5, and 15 minutes, with a long break after four focus sessions.
- Pause, resume, reset, or stop a session. The timer keeps its end time across
  navigation and app restarts, and history records active time without pauses.
- Associate sessions with custom activities or activities added from Daily.
- Use the single Break mode. Focus chooses the short or long duration based
  on the current cycle.
- Browse recorded sessions in Calendar or open Focus history for totals and
  activity breakdowns. Focus is available in Home and navigation settings.
- Android completion notifications are subject to permission and device
  scheduling. The timer still works if notifications are unavailable.

See the [Focus specification](specs/009-focus/spec.md).

## Settings

Open Settings from the gear in any feature. The screen has four sections.

- **Appearance** offers Classic and Retro previews, six color palettes, and a
  reset button. Classic also offers Soft, Playful, and Minimal visual styles.
- **Navigation** lets you choose and reorder up to four bottom-bar shortcuts.
  Home is always available and opens every feature.
- **Focus** opens timer settings for session and break lengths, cycles, and
  completion alerts.
- **Language** switches the active session between Spanish and English. Local
  [Spanish](assets/i18n/es.json) and [English](assets/i18n/en.json) translations
  also drive localized dates and controls.

## Appearance customization

Choose Vanilla, Sage, Rose, Sky, Lavender, or Peach with either interface style.
ThemeViewModel restores appearance preferences from Drift at startup. The
defaults are Classic, Soft, and Vanilla.

Classic uses a two-column Home grid and keeps its visual style preference when
switching to Retro. Retro uses the bundled Press Start 2P font and Pixelarticons.
It shows an arcade menu on Home, framed panels in the note editor and Daily,
square calendar cells and date selections, and block meters in Daily and Focus.
Drawing in Retro uses a 48 × 48 grid. Saved pixel strokes retain their appearance
when reopened in Classic.

See the [UI Styles specification](specs/006-ui-styles/spec.md).

## Development checks

Run these commands before submitting changes:

```text
dart run build_runner build
dart format lib test
flutter analyze
flutter test
```

Android tooling is configured with Android Gradle Plugin 9.3.1, Kotlin 2.4.20,
and Gradle 9.5.0, which meet the current Flutter compatibility minimums.
Android debug builds and emulator verification are run by the implementation
owner.


## SDD and TDD workflow

Feature work follows the approved Spec-Driven Development flow:

1. Define the feature in `specs/<feature>/spec.md`.
2. Create the technical plan and requirement mapping in `plan.md`.
3. Generate executable tasks in `tasks.md`.
4. Implement only the approved scope.
5. Validate requirements, tests, analysis, formatting, and documentation.

Feature specifications and implementation artifacts are tracked under
[`specs/`](specs/), including the implemented Daily feature in
[`specs/004-daily/`](specs/004-daily/) and the implemented Personal Journal in
[`specs/005-personal-journal/`](specs/005-personal-journal/).

Implementation follows TDD: **Red -> Green -> Refactor**. A regression or new
behavior should have an automated test before its implementation, and test
results are reported only after the command has actually been executed.
