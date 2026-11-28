# Feature 006 — UI Styles

## Current delivery

Classic and Retro are the available interface styles. Paper and Neo are deferred.
Older saved values for either deferred style resolve to Classic. Retro uses its own visual treatment and works with all six palettes. The visual
style selector is available in Classic, where Soft, Playful and Minimal are
remembered independently of the interface style.

Retro uses the bundled Press Start 2P font and the Pixelarticons Flutter library.
The Home launcher becomes an arcade menu, navigation uses pixel icons, shared
controls use squared shapes, Calendar uses square cells, and Focus shows a
framed timer with a block meter. Drawings created in Retro use a 48-by-48 pixel
grid and retain their pixelated appearance when reopened in Classic.

The original design brief follows for reference.

## 1. Overview

Introduce a new personalization category called **UI Style**, allowing users to significantly transform Daymark's interface while preserving its functionality, stored data and existing personalization settings.

UI Style must be independent of Visual Style and Color Palette.

The application must support four UI Styles:

- Classic
- Retro
- Paper
- Neo

Classic represents the existing Daymark interface and must remain the default for existing and new users.

## 2. Personalization system

The personalization system must contain three independent dimensions.

| Category | Options |
|---|---|
| UI Style | Classic, Retro, Paper, Neo |
| Visual Style | Soft, Playful, Minimal |
| Color Palette | Vanilla, Sage, Rose, Sky, Lavender, Peach |

All combinations must be supported, providing a total of 72 possible configurations.

Changing any of these preferences must not reset or modify the other preferences.

### Responsibilities

- UI Style defines component geometry, typography, iconography, layouts, navigation appearance and decorative elements.
- Visual Style defines the level of decoration, softness, visual density and expressive details.
- Color Palette defines semantic application colors.

UI Style determines the design identity. Visual Style must adapt to that identity without overriding its fundamental characteristics.

## 3. User stories

### US-001 — Select UI Style (P1)

As a user, I want to select a UI Style so that I can personalize the appearance of Daymark.

Acceptance criteria:

- The personalization screen contains a new UI Style section.
- Four selectable options are displayed.
- Every option includes a representative visual preview.
- The currently selected style is clearly identified.
- Changes are applied immediately without restarting the application.

### US-002 — Retro UI (P1)

As a user, I want Daymark to look like a classic pixel-art video game.

Acceptance criteria:

- Components have pixelated borders and rectangular geometry.
- Buttons resemble retro video game controls.
- Navigation resembles an old video game menu.
- Headings use a pixel-inspired font.
- Tasks, notes, calendar events and journal entries retain all existing functionality.
- Text remains readable and accessible.

### US-003 — Paper UI (P1)

As a user, I want Daymark to feel like a personal physical notebook.

Acceptance criteria:

- Notes resemble physical sticky notes.
- Tasks resemble handwritten checklists.
- Journal entries resemble notebook pages.
- Calendar elements resemble a printed personal planner.
- Decorative elements adapt to the selected Visual Style.
- Paper effects do not interfere with text readability.

### US-004 — Neo UI (P1)

As a user, I want Daymark to resemble a futuristic modular productivity dashboard.

Acceptance criteria:

- Information is presented using modular layouts.
- Dashboard sections use responsive Bento Grid structures where appropriate.
- Components feature geometric borders and compact metadata.
- Progress indicators are displayed where supported by existing data.
- Navigation has a futuristic appearance without compromising usability.

### US-005 — Combine personalization preferences (P1)

As a user, I want to combine UI Style, Visual Style and Color Palette independently.

Acceptance criteria:

- Changing the UI Style preserves the other two preferences.
- All 72 combinations are supported.
- No UI Style introduces a fixed color palette.
- All components obtain their colors from the active theme.

### US-006 — Persist personalization (P1)

As a user, I want Daymark to remember my selected UI Style.

Acceptance criteria:

- The selected UI Style is stored locally.
- The preference survives application restarts.
- Existing installations default to Classic when no UI Style preference exists.
- Invalid or unsupported stored values safely fall back to Classic.
- No existing user content is modified.

## 4. UI design specifications

### 4.1 Classic

Preserve the current Daymark interface.

Design characteristics:

- Existing component layouts.
- Existing typography.
- Existing navigation.
- Existing cards and dialogs.
- Existing Visual Style behavior.

Classic must not introduce visual regressions.

### 4.2 Retro — Pixel Game

Design direction: classic 8-bit and 16-bit video game interfaces.

Geometry:

- Rectangular components.
- Pixel-stepped corners instead of conventional rounded corners.
- Solid borders between 2 and 4 logical pixels.
- Offset shadows between 3 and 4 logical pixels.
- Consistent 4-pixel spacing increments.

Typography:

- Pixel-inspired font for headings and short labels.
- Readable standard font for long text, journal entries and input fields.
- Avoid pixel fonts for large paragraphs.

Components:

- Buttons: rectangular with pixel borders and solid offset shadows.
- Selected buttons: pressed appearance.
- Cards: game inventory panels.
- Checkboxes: square pixel-style controls.
- Navigation: retro game menu with pixel-inspired icons.
- Dialogs: classic video game message windows.
- Progress indicators: segmented bars.

Feature appearance:

- Notes: inventory-style panels.
- Tasks: quest-list appearance without changing task terminology.
- Calendar: pixel-grid calendar.
- Journal: retro game logbook.
- Drawing editor: pixel-style controls around an unrestricted drawing canvas.

Animations:

- Short stepped transitions.
- Button press displacement.
- No excessive continuous animations.

Layout reference:

```text
+-----------------------------+
| DAYMARK              [MENU] |
+-----------------------------+
| TODAY                       |
| +-----------+ +-----------+ |
| | NOTES     | | TASKS     | |
| |           | | [###--]   | |
| +-----------+ +-----------+ |
|                             |
| +-------------------------+ |
| | CALENDAR                | |
| |  M  T  W  T  F  S  S    | |
| +-------------------------+ |
+-----------------------------+
| HOME  NOTES  TASKS  JOURNAL |
+-----------------------------+
```

### 4.3 Paper — Personal Notebook

Design direction: physical notebooks, planners and bullet journals.

Geometry:

- Paper-like surfaces.
- Subtle irregular decorative edges.
- Small card rotations for decorative note cards only.
- Comfortable spacing and generous writing areas.
- Horizontal ruled lines where appropriate.

Typography:

- Handwritten-style typography for headings.
- Standard readable typography for content and form fields.

Components:

- Buttons: paper labels or notebook tabs.
- Cards: paper sheets and sticky notes.
- Checkboxes: handwritten-inspired checklist controls.
- Navigation: notebook index tabs.
- Dialogs: paper sheets.
- Separators: ruled or hand-drawn lines.

Feature appearance:

- Notes: sticky notes with optional tape or paper clip decorations.
- Tasks: notebook checklist.
- Calendar: printed planner.
- Journal: personal notebook with page-like reading layout.
- Drawing editor: sketchbook appearance around the existing drawing functionality.

Decorations must not intercept pointer events or obstruct interactive controls.

Layout reference:

```text
+-----------------------------+
|       My Daymark            |
|  -------------------------  |
|  Today's planner           |
|                             |
|  +----------+ +----------+  |
|  | Note     | | To-do    |  |
|  |          | | [ ] Task |  |
|  +----------+ +----------+  |
|                             |
|  Calendar                   |
|  -------------------------  |
|  Journal                    |
|  -------------------------  |
| [Home] [Notes] [Tasks] [...]|
+-----------------------------+
```

### 4.4 Neo — Futuristic Dashboard

Design direction: modern futuristic dashboards and modular digital workspaces.

Geometry:

- Geometric components.
- Modular Bento Grid layouts.
- Thin borders between 1 and 2 logical pixels.
- Clear alignment between modules.
- Compact metadata sections.
- Consistent 8-pixel spacing increments.

Typography:

- Geometric sans-serif headings.
- Optional monospaced typography for dates, counters and numeric metadata.
- Standard readable typography for content.

Components:

- Buttons: geometric controls with clear selected states.
- Cards: modular information panels.
- Checkboxes: compact geometric controls.
- Navigation: futuristic control bar.
- Dialogs: structured control panels.
- Progress indicators: segmented or linear indicators.

Feature appearance:

- Notes: modular information cards.
- Tasks: task management dashboard.
- Calendar: structured event modules.
- Journal: chronological timeline.
- Drawing editor: digital workspace with a dedicated toolbar.

Progress indicators must represent actual application data. Do not generate fictional statistics.

Layout reference:

```text
+-----------------------------+
| DAYMARK              [USER] |
| 25 NOV                      |
+-----------------------------+
| +-----------+ +-----------+ |
| | TASKS     | | NOTES     | |
| | 3 / 5     | | 08        | |
| | [###--]   | |           | |
| +-----------+ +-----------+ |
| +-------------------------+ |
| | CALENDAR                | |
| | Upcoming events         | |
| +-------------------------+ |
| +-----------+ +-----------+ |
| | JOURNAL   | | REMINDERS | |
| +-----------+ +-----------+ |
+-----------------------------+
|     NAVIGATION MODULE       |
+-----------------------------+
```

## 5. UI Style and Visual Style composition

### Classic

- Soft: existing soft surfaces and rounded components.
- Playful: existing expressive decorations.
- Minimal: existing clean and simplified appearance.

### Retro

- Soft: subtle pixel borders and reduced contrast between decorative surfaces.
- Playful: expressive pixel decorations and game-inspired details.
- Minimal: simple rectangular panels without unnecessary decorations.

### Paper

- Soft: subtle paper textures and gentle shadows.
- Playful: tape, paper clips, illustrations and decorative stickers.
- Minimal: clean notebook pages with restrained separators.

### Neo

- Soft: subtle geometric surfaces and gentle depth.
- Playful: expressive geometric patterns and accent details.
- Minimal: compact modules, thin borders and minimal decoration.

Visual Style must never remove the defining design characteristics of the active UI Style.

## 6. Personalization screen

Add a new UI Style section above the existing Visual Style and Color Palette sections.

UI reference:

```text
Personalization

UI Style
Choose your interface

+-------------+ +-------------+
|   Preview   | |   Preview   |
|   Classic   | |   Retro     |
|      ✓      | |             |
+-------------+ +-------------+

+-------------+ +-------------+
|   Preview   | |   Preview   |
|   Paper     | |   Neo       |
+-------------+ +-------------+

Visual Style
[Soft] [Playful] [Minimal]

Color Palette
[Existing palette selector]

Live preview
+-----------------------------+
| Current combined appearance |
+-----------------------------+
```

Layout requirements:

- Use a two-column grid for UI Style selection on standard mobile screens.
- Use one column when the available width is insufficient.
- Use four columns on sufficiently wide screens.
- Card spacing: 12 logical pixels.
- Section spacing: 24 logical pixels.
- Screen horizontal padding: 16 logical pixels.
- Minimum interactive target: 48 × 48 logical pixels.
- Use a visible selection indicator in addition to color.
- Preview cards must adapt to the selected Color Palette.
- Preview cards must use local Flutter widgets rather than remote images.

## 7. Responsive layout

The interface must support different mobile screen sizes, landscape orientation and larger screens.

Recommended layout breakpoints:

| Available width | Layout |
|---|---|
| Below 360 dp | Compact, single-column where required |
| 360–599 dp | Standard mobile layout |
| 600–839 dp | Expanded tablet layout |
| 840 dp and above | Wide layout |

Requirements:

- Use LayoutBuilder and available parent constraints.
- Avoid calculating component widths exclusively from device screen width.
- Preserve existing scroll behavior.
- Prevent RenderFlex overflow.
- Support increased system text scaling.
- Do not truncate essential information.
- Allow content to grow vertically.

Illustrative Flutter structure:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    final width = constraints.maxWidth;

    final columns = width >= 840
        ? 4
        : width >= 360
            ? 2
            : 1;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 190,
      ),
      itemCount: UiStyle.values.length,
      itemBuilder: (context, index) {
        return UiStylePreviewCard(
          style: UiStyle.values[index],
        );
      },
    );
  },
);
```

The fixed preview extent is an illustrative baseline. Adapt the height or layout when larger text scaling requires additional space.

## 8. Functional requirements

- FR-001: The system MUST provide Classic, Retro, Paper and Neo UI Styles.
- FR-002: Classic MUST remain the default style.
- FR-003: UI Style MUST be independent of Visual Style and Color Palette.
- FR-004: All 72 personalization combinations MUST be supported.
- FR-005: UI Style changes MUST be applied reactively.
- FR-006: The selected style MUST persist locally.
- FR-007: Existing data MUST remain unchanged.
- FR-008: Every existing feature MUST remain accessible in all styles.
- FR-009: All styles MUST use semantic theme colors.
- FR-010: User-facing strings MUST use the existing localization system.
- FR-011: The personalization screen MUST provide visual style previews.
- FR-012: Styles MUST support responsive layouts.
- FR-013: Business logic MUST remain independent of UI Style.
- FR-014: Drawing functionality MUST remain isolated from parent scrolling.
- FR-015: Decorative elements MUST NOT interfere with interactions.
- FR-016: Classic MUST preserve existing interface behavior.
- FR-017: All required fonts and visual assets MUST be available offline.
- FR-018: All styles MUST support accessible touch targets and readable text.
- FR-019: Style-specific animations MUST respect reduced-motion preferences.
- FR-020: Invalid stored UI Style values MUST safely fall back to Classic.

## 9. Architecture and implementation constraints

Continue using the existing Daymark architecture:

- Flutter.
- MVVM.
- Provider and ChangeNotifier.
- Drift and SQLite for existing application data.
- Existing local personalization persistence mechanism.
- Existing localization system.
- Offline-first operation.

Do not duplicate repositories, domain entities or feature ViewModels.

UI Style must remain a presentation-layer concern.

Introduce a UI Style enum:

```dart
enum UiStyle {
  classic,
  retro,
  paper,
  neo,
}
```

The existing personalization state must expose the three independent preferences:

```dart
final UiStyle uiStyle;
final VisualStyle visualStyle;
final ColorPalette colorPalette;
```

Adapt existing personalization classes instead of creating a competing settings system.

### 9.1 Design tokens

Introduce style-specific design tokens, using the existing theme infrastructure or a ThemeExtension where appropriate.

Example structure:

```dart
class UiStyleTokens {
  final double borderWidth;
  final double cornerRadius;
  final double cardSpacing;
  final double buttonElevation;
  final double contentPadding;

  const UiStyleTokens({
    required this.borderWidth,
    required this.cornerRadius,
    required this.cardSpacing,
    required this.buttonElevation,
    required this.contentPadding,
  });
}
```

Design tokens alone are insufficient for implementing the new styles.

Use shared components with style-specific rendering when geometry, decorations, typography or layout differ significantly.

### 9.2 Shared components

Recommended components:

```text
DaymarkCard
DaymarkButton
DaymarkCheckbox
DaymarkNavigationBar
DaymarkDialog
DaymarkSectionHeader
DaymarkProgressIndicator
DaymarkNoteCard
DaymarkTaskTile
DaymarkJournalCard
UiStylePreviewCard
```

Feature screens should consume shared styled components rather than contain repeated UI Style conditionals.

Illustrative implementation:

```dart
switch (uiStyle) {
  case UiStyle.classic:
    return ClassicCard(child: child);

  case UiStyle.retro:
    return RetroCard(child: child);

  case UiStyle.paper:
    return PaperCard(child: child);

  case UiStyle.neo:
    return NeoCard(child: child);
}
```

Style-specific screen layouts are permitted when the presentation differs substantially, but they MUST reuse the same feature state, callbacks and business logic.

### 9.3 Proposed directory structure

```text
lib/
  core/
    theme/
      ui_style.dart
      ui_style_tokens.dart
      ui_style_resolver.dart

      styles/
        classic/
        retro/
        paper/
        neo/

      components/
        daymark_card.dart
        daymark_button.dart
        daymark_checkbox.dart
        daymark_dialog.dart
        daymark_navigation_bar.dart
        daymark_section_header.dart

  features/
    settings/
      presentation/
        widgets/
          ui_style_selector.dart
          ui_style_preview_card.dart
```

This directory structure is a reference. Inspect the existing repository before implementation and reuse its current naming conventions and architecture.

### 9.4 Theme colors

All UI Styles MUST use semantic colors from the active ColorScheme and existing palette tokens.

Examples:

```dart
final colors = Theme.of(context).colorScheme;

colors.primary;
colors.onPrimary;
colors.surface;
colors.onSurface;
colors.surfaceContainer;
colors.outline;
colors.error;
```

Do not introduce hardcoded style-specific colors.

Retro must not force a green Game Boy palette.

Paper must not force a beige palette.

Neo must not force a dark neon palette.

Each style must work with every existing Color Palette.

## 10. Drawing functionality

Preserve the existing shared drawing implementation.

- Drawing creation and editing must occur in the dedicated drawing editor.
- The canvas must not be wrapped inside a scrollable parent.
- Drawing gestures must not move the surrounding interface.
- Style-specific decorations must remain outside the interactive canvas.
- Existing drawing serialization must remain compatible.
- Changing UI Style must not modify drawing strokes, colors or saved drawing data.

## 11. Localization

Extend the existing Spanish and English localization files.

Spanish:

- UI Style: Estilo de interfaz
- Classic: Clásico
- Retro: Retro
- Paper: Cuaderno
- Neo: Neo

English:

- UI Style: UI Style
- Classic: Classic
- Retro: Retro
- Paper: Paper
- Neo: Neo

Include localized descriptions, accessibility labels and preview content.

Do not hardcode user-facing text inside widgets.

## 12. Testing requirements

### Unit tests

- UI Style enum serialization and deserialization.
- Default Classic preference.
- Invalid preference fallback.
- Preference persistence.
- Independence of personalization preferences.
- Style token resolution.
- All 72 combinations resolve successfully.

### Widget tests

- UI Style selector displays four options.
- Selected style is visually identifiable.
- Style changes rebuild the application theme and relevant layouts.
- Existing Visual Style and Color Palette remain unchanged.
- Shared components render under every UI Style.
- No layout overflow at supported screen widths.
- Increased text scaling remains supported.
- Existing navigation and dialogs remain functional.
- Drawing gestures do not scroll the parent interface.

### Integration tests

- Select a style and restart the application.
- Create, edit and delete notes under different styles.
- Create, edit and complete tasks under different styles.
- Access and modify calendar events.
- Create, edit and delete journal entries.
- Create and edit drawings.
- Switch styles without losing application data.

### Visual regression tests

Create representative golden tests covering:

- Classic default appearance.
- Retro + Playful + Lavender.
- Paper + Soft + Sage.
- Neo + Minimal + Sky.
- Personalization screen.
- Home screen.
- Notes screen.
- Tasks screen.
- Calendar screen.
- Journal screen.
- Drawing editor.

## 13. Success criteria

- SC-001: Users can select any of the four UI Styles.
- SC-002: All 72 combinations resolve without errors.
- SC-003: All styles provide a recognizably different visual identity.
- SC-004: Style changes persist across application restarts.
- SC-005: Existing application data remains unchanged.
- SC-006: Classic retains its previous visual behavior.
- SC-007: All existing features remain functional.
- SC-008: No layout overflows occur in the defined test configurations.
- SC-009: The personalization system operates entirely offline.
- SC-010: Flutter analyze and the existing and new automated tests pass.

## 14. Out of scope

- New business features.
- Cloud synchronization.
- Authentication.
- User-created UI Styles.
- Downloadable themes.
- Online theme marketplace.
- Paid customization.
- Custom user fonts.
- Changes to existing domain models.
- Changes to drawing serialization.
- New task or journal functionality.
- Migration of existing user content.

## 15. Implementation principles

Follow Spec-Driven Development and Test-Driven Development.

Inspect existing code before introducing new abstractions.

Implement shared styling infrastructure before migrating individual screens.

Avoid unnecessary dependencies.

Bundle only appropriately licensed fonts and visual assets.

Preserve accessibility, offline support, localization and MVVM separation.

Do not consider a UI Style complete if it only changes colors, fonts or border radius. Each style must provide distinct component rendering and appropriate layout adaptations.
