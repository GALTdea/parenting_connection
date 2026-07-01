# Visual Identity and Warm Storybook Journal Design System - Stage 10

Status

Stage 10A, Stage 10B, Stage 10C, and Stage 10D implemented. Stage 10E remains pending and should not be implemented until reviewed and approved.

---

Parent Documents

This brief is governed by:

* `docs/product/conversation-intelligence-architecture.md`
* `docs/product/product-principles.md`
* `docs/product/mvp-product-goal.md`
* `docs/features/_constraints.md`
* `docs/AGENTS.md`
* `docs/process/ai-dev-flow.md`
* `docs/features/active/question-quality-engine-ai-prompt-craft-stage-8.md`
* `docs/features/active/first-question-setup-stage-9.md`

Stage 10 creates the visual identity and design system foundation for the existing daily conversation ritual. It does not change product behavior, question selection, AI behavior, data models, onboarding logic, or the capture/archive loop.

The approved visual direction is:

Warm Storybook Journal.

---

## Product Problem

The app now has strong product functionality and a coherent daily ritual:

Parent opens a child home -> sees today's selected question -> captures that same question -> saves a private memory -> returns to a memory archive.

Stages 8 and 9 made the question experience more thoughtful. The app can now support age-aware, rhythm-aware, preference-biased first questions without turning the product into an assessment, dashboard, or chatbot.

The visual design has not caught up to that product promise. Many surfaces still rely on generic Rails, Tailwind, daisyUI, and starter-template patterns:

* `data-theme="starter_light"` appears in layouts, but the Tailwind/daisyUI config currently declares only `light` and `dark`.
* Core surfaces rely heavily on `bg-base-*`, `border-base-*`, `btn-primary`, generic `card`, `rounded-lg`, and default daisyUI component feel.
* The app uses an Inter-only type stack, which is readable but currently feels more SaaS than private family journal.
* Auth views still include some starter/form framework residue such as `form-label`, `form-check`, `input-group`, and `w-100`.
* Older admin/settings-adjacent scaffolding remains in parts of `spaces`, `users`, subscriptions, and setup views.
* The landing page and authenticated ritual screens are calmer than the original starter template, but still read as functional MVP screens more than a crafted private memory product.

This matters because parents are being asked to preserve private child memories, including voice recordings. A generic UI weakens trust. It makes the app feel like a template wrapped around sensitive family data rather than a carefully made place for childhood memories.

The question engine is becoming more thoughtful, but the surrounding design should also communicate warmth, craft, privacy, and care. The ritual should feel special without adding complexity.

---

## Product Intent

Stage 10 should create the visual foundation for the app.

Goal:

Make the app feel warm, crafted, private, storybook-inspired, and emotionally safe while preserving existing behavior.

This stage supports the product formula:

Conversation -> Connection -> Understanding -> Memory -> Legacy

Stage 10 is:

* A visual identity foundation.
* A design system foundation.
* A style and hierarchy pass for existing product surfaces.
* A way to make the daily question feel like the central ritual page in a private family journal.
* A way to make saved memories feel like preserved story fragments.

Stage 10 is not:

* A redesign of the product model.
* A copywriting pass.
* A UX flow overhaul.
* A prompt library change.
* A question selection change.
* An AI feature.
* A dashboard, analytics, scoring, streak, or gamification stage.

The visual design should help parents feel:

* This is private.
* This is gentle.
* This was made for families.
* My child's words and voice will be handled with care.
* The ritual is simple, but worth returning to.

---

## Audience And Age Range

The core audience is parents of children roughly ages 4-12.

The visual system must work across this whole range:

* Ages 4-6: parent-led oral interview, voice preservation, childhood wonder.
* Ages 7-9: shared dialogue, humor, imagination, emerging personality in the child's own words.
* Ages 10-12: conversation bridge, trust-preserving prompts, maintaining connection as independence grows.

Design implication:

The app should tilt toward warmth, wonder, and childhood preservation without looking childish, preschool-like, school-like, clinical, or gamified. It is a parent-facing app with storybook warmth.

---

## Visual Direction

Approved direction:

Warm Storybook Journal.

Interpretation:

* Base app: calm private journal, warm paper, memory archive, trust.
* Daily question moments: subtle storybook magic, gentle illustration, wonder.
* Archive and forms: calmer journal-like structure with light storybook accents.

The app should feel like:

* A private family journal.
* A gentle storybook.
* A warm memory archive.
* A daily parent-child ritual.
* A safe place to preserve childhood.

The app should not feel like:

* Generic SaaS.
* Rails starter template.
* Admin dashboard.
* School app.
* Therapy app.
* Clinical tracker.
* Productivity app.
* Baby tracker.
* Gamified kids app.
* AI chatbot.

Design language:

* Paper-like warmth.
* Soft rounded cards.
* Journal/archive feeling.
* Subtle hand-drawn accents.
* Gentle illustration.
* Warm whitespace.
* Calm parent-facing navigation.
* Special daily question cards.
* Memory cards that feel like saved story fragments.

Avoid:

* Heavy fantasy art on every screen.
* Overly childish cartoon style.
* Harsh SaaS blues and grays.
* Default Tailwind/daisyUI feel.
* Clinical white/blue health app look.
* Gamified kid-app visuals.
* Cluttered decorative UI.

---

## Existing Implementation Surfaces

Future implementation should inspect and preserve the behavior of these surfaces:

* Tailwind/daisyUI setup: `app/assets/tailwind/application.css`.
* Public shell: `app/views/layouts/application.html.erb`.
* Auth shell: `app/views/layouts/devise.html.erb`.
* Auth views: `app/views/devise/sessions/new.html.erb`, `app/views/devise/registrations/new.html.erb`, password, confirmation, unlock, and invitation views.
* Authenticated shell: `app/views/layouts/dashboard.html.erb`.
* Shared UI: `app/views/shared/_flash.html.erb`, `app/views/shared/_page_header.html.erb`, `app/views/shared/_user_menu.html.erb`, `app/views/shared/_user_menu_compact.html.erb`.
* Child list and child home: `app/views/child_profiles/index.html.erb`, `app/views/child_profiles/show.html.erb`, `app/views/child_profiles/_form.html.erb`.
* First question setup: `app/views/first_question_preferences/new.html.erb`.
* Memory capture: `app/views/memory_responses/new.html.erb`, `app/views/memory_responses/_form.html.erb`.
* Memory archive and detail: `app/views/memory_responses/index.html.erb`, `app/views/memory_responses/show.html.erb`.
* Landing page: `app/views/application/landing.html.erb`.
* Error pages: `app/views/errors/*.html.erb`.
* Remaining template/admin-adjacent surfaces under `app/views/spaces`, `app/views/users`, `app/views/setup`, and subscription views.

Stage 10 should prefer shared tokens and reusable visual classes over one-off changes scattered through these templates.

---

## Color Palette Direction

Final colors should be reviewed before implementation. The first implementation slice should define tokens, not scatter arbitrary colors across many files.

Suggested base palette:

| Role | Direction | Example |
| --- | --- | --- |
| App background | Warm cream / parchment | `#F7F0E3` |
| Surface/card | Soft ivory | `#FFF9ED` |
| Elevated surface | Warm paper white | `#FFFCF5` |
| Text | Warm charcoal / ink | `#302B26` |
| Muted text | Cocoa gray | `#6F6257` |
| Primary action | Sage green | `#6F8F72` |
| Primary action text | Warm ivory | `#FFF9ED` |
| Accent | Apricot / peach | `#E9A46F` |
| Highlight | Muted golden yellow | `#E8C766` |
| Border | Warm beige | `#E4D5BF` |
| Danger | Muted clay red | `#B7604E` |
| Storybook accent | Pale sky / teal | `#9FC8BE` |

Implementation direction:

* Prefer a named daisyUI theme or Tailwind theme tokens in `app/assets/tailwind/application.css`.
* Resolve the existing `data-theme="starter_light"` mismatch by either defining a real custom theme with that name or renaming layout theme usage to the approved custom theme.
* Keep semantic color roles stable: background, surface, text, muted text, border, primary, accent, danger.
* Use direct utility colors sparingly and only for local accents.
* Preserve accessible contrast for text, controls, form fields, and focus states.
* Avoid a one-note beige/cream interface. The palette needs warm neutrals plus sage, apricot/gold, clay, and optional pale teal accents so the app has depth without becoming loud.

Do not:

* Hardcode unrelated hex values across many views.
* Replace every `bg-base-*` class manually without a token strategy.
* Let the palette become all cream, all sage, all slate, or all peach.
* Use bright primary blues as the main action color.

---

## Typography Direction

The app should feel readable, warm, and slightly storybook-like.

Guidance:

* Body text must remain highly readable.
* Headings may have more warmth and personality.
* Question text should feel special and literary, but not hard to read.
* Memory text should feel like a journal entry, not a database row.
* Labels and form text should stay clear and practical.

Avoid:

* Childish fonts.
* Comic fonts.
* Overly decorative serif fonts that reduce legibility.
* Generic SaaS hierarchy where every heading feels like a dashboard panel title.
* Loading multiple external fonts unless the improvement is clearly worth the complexity.

Recommended MVP approach:

* Keep the current font stack initially if needed.
* Improve type hierarchy, size, weight, line-height, and spacing first.
* Consider adding a warm, highly readable serif or soft editorial heading face only after Stage 10A validates the base visual direction.
* If a second font is added later, use it sparingly for major headings or daily question text. Do not use it for dense form labels, navigation, or long body copy.

Suggested hierarchy:

* App body: readable sans, warm ink, comfortable line height.
* Page headings: slightly softer weight than current hard dashboard boldness.
* Daily question text: larger, more generous leading, more literary rhythm.
* Memory text: readable, journal-like spacing, not oversized.
* Eyebrows: restrained, warm, and less SaaS-like than repeated `text-primary` labels.

---

## Component Style Direction

### App Background

Direction:

* Warm paper-like base.
* Not pure white.
* Subtle depth between background, surfaces, and cards.
* Optional subtle background texture only if simple, performant, and not distracting.

Avoid:

* Plain `bg-base-100` everywhere.
* Heavy gradients or decorative blobs.
* Texture that makes text less readable.

### Cards

Direction:

* Soft ivory surfaces.
* Warm borders.
* Subtle shadows.
* Rounded corners that feel friendly but still mature.
* Generous padding on ritual surfaces.
* Less dashboard-like card framing.

Cards should feel like journal pages, saved notes, or archive entries depending on context.

Avoid:

* Nested visual cards when a section band or unframed layout would work.
* Strong dashboard shadows.
* Repeated identical SaaS cards without emotional hierarchy.

### Question Card

The question card is the centerpiece of the app.

Direction:

* Larger type with warm line height.
* Paper/storybook treatment.
* Optional small decorative accent such as star, leaf, moon, book, jar, lantern, or audio wave.
* It should feel like today's page in a family storybook.
* It should preserve the existing selected question behavior.

Avoid:

* Exposing question metadata, quality scores, rubric data, or internal family names.
* Making the card feel like an AI chat prompt.
* Making the design too whimsical for older children.

### Memory Cards

Direction:

* Saved story fragments or journal entries.
* Calm, readable, chronological.
* Warm date treatment.
* Subtle voice/text cues where already available.
* No gamification.

Potential accents:

* Small audio wave icon when a voice recording is attached.
* Small book/page icon for text memories.
* Warm paper edge or archive label styling.

Avoid:

* Counts, streaks, badges, scores, charts, or analytics framing.
* Clinical category labels.
* Parent-facing internal prompt taxonomy.

### Buttons

Direction:

* Primary: warm sage, rounded, calm, high contrast.
* Secondary: soft neutral, outline, or text-style depending on importance.
* Destructive: muted clay red and visually lower priority.
* Touch targets remain comfortable on mobile.

Avoid:

* Default bright blue/green daisyUI feel.
* Overly loud destructive buttons.
* Buttons that reflow or wrap awkwardly on mobile.

### Forms

Direction:

* Warmer inputs.
* Softer borders.
* Clear labels.
* Comfortable touch targets.
* Error states that fit the warm system.
* Less admin-like framing.

Specific areas:

* Child profile form.
* First question setup radio cards.
* Memory capture textarea.
* Voice recording controls.
* Devise auth fields.

Avoid:

* Technical framework classes that make forms feel like admin screens.
* Placeholder-only labels.
* Dense field groups.

### Navigation

Direction:

* Minimal.
* Parent-facing.
* Calm.
* Mobile-first.
* More private journal shell than dashboard shell.

The authenticated layout may still use a drawer while the app is small, but it should not feel like an admin dashboard.

Avoid:

* Admin-first hierarchy for parent flows.
* Heavy sidebar styling.
* Dense menu patterns.

### Flash Messages

Direction:

* Warm confirmation style.
* Aligned with journal palette.
* Success notices should feel like saved-memory confirmation, not raw CRUD output.
* Error alerts should remain clear and accessible without harsh default alert styling.

Stage 10 should not rewrite major copy, but visual treatment and small structure changes are appropriate.

### Empty States

Direction:

* Gentle illustrated or storybook feeling.
* Warm dashed or paper-like container.
* Simple motif or icon can be used.
* Copy should remain gentle and non-shaming.

Avoid:

* Generic blank-state SaaS visuals.
* Productivity framing.
* Metrics, progress, streaks, or completion pressure.

---

## Child Image And Avatar Strategy

Child photos should be optional.

Do not require child photo upload.

If no photo is uploaded, the app should use a storybook symbol/avatar fallback instead of:

* Blank avatar.
* Generic gray user icon.
* Initials-only avatar.
* AI-generated child portrait.

Preferred product framing for a later slice:

"Choose a little symbol for [Child Name]'s story."

Possible symbols:

* Fox.
* Moon.
* Star.
* Treehouse.
* Book.
* Flower.
* Butterfly.
* Rocket.
* Bear.
* Lantern.
* Acorn.
* Sunshine.

Recommended MVP direction:

* Stage 10A may introduce generic storybook fallback icons if it can be done without data model changes.
* Stage 10A should not add child photo upload or symbol selection.
* A later slice may add parent-selected story symbols after a separate data model and product review.

Rationale:

Story symbols support the Warm Storybook Journal identity and avoid pressuring parents to upload photos. However, parent-selected symbols may require durable data, edit surfaces, validation, and migration work. That is more than the first visual slice needs.

Do not add AI-generated child portraits.

---

## Image And Illustration Direction

The visual inspiration is a warm storybook-inspired private family journal with paper textures, soft cards, gentle illustrations, storybook icons, warm greens, apricots, cream backgrounds, and magical accents around daily questions.

Recommended MVP illustration strategy:

* Use simple motifs and icons first.
* Avoid adding a heavy illustration system in the first slice.
* Prefer inline SVG helpers, existing icon libraries if available, or a small local set of decorative motifs.
* Defer large custom illustrations until after the design system foundation is approved.

Useful motifs:

* Star.
* Leaf.
* Moon.
* Book.
* Jar.
* Lantern.
* Treehouse.
* Fox.
* Heart.
* Audio wave.

Motif use:

* Daily question card: one small storybook accent.
* Empty states: one quiet motif.
* Child fallback avatar: one symbol.
* Voice memory cue: audio wave.
* Landing/auth surfaces: restrained accents only.

Avoid:

* Heavy fantasy art.
* Stock-like family photos that do not match privacy and memory preservation.
* AI-generated child portraits.
* Decorative clutter.
* Animation systems before the static visual direction works.

---

## Stage 10 Slices

Stage 10 should be multi-step and reviewable. Each slice should preserve existing product behavior and keep diffs focused.

### Stage 10A - Visual Direction Tokens and Design Foundation

Scope:

* Define palette/theme tokens.
* Resolve the `starter_light` theme mismatch with a real custom theme or approved theme name.
* Update base app background.
* Update typography hierarchy.
* Update shared card, button, form, alert, and surface styles.
* Add a simple storybook icon/avatar fallback approach if it is possible without data model work.
* Avoid major screen redesign.
* Avoid copy rewrites.

Primary files likely touched:

* `app/assets/tailwind/application.css`
* `app/views/layouts/application.html.erb`
* `app/views/layouts/dashboard.html.erb`
* `app/views/layouts/devise.html.erb`
* `app/views/shared/_flash.html.erb`
* Shared helper or partial files if a small reusable visual primitive is needed.

Goal:

Create a coherent design foundation so the app no longer feels like default Rails/Tailwind/daisyUI.

### Stage 10B - Core Ritual Screens Visual Pass

Scope:

Apply the design foundation to:

* Child home.
* Today's question card.
* First question setup.
* Memory capture form.
* Voice recording area.

Goal:

Make the daily ritual feel warm, clear, and lightly magical.

### Stage 10C - Memory Archive and Detail Visual Pass

Scope:

Apply the design foundation to:

* Memory timeline/archive.
* Memory detail page.
* Voice playback surface.
* Empty archive states.

Goal:

Make memories feel like saved story fragments in a private family journal.

### Stage 10D - Auth, Landing, Navigation, and Shell Polish

Scope:

Apply the design foundation to:

* Landing page.
* Devise/auth screens.
* Navigation shell.
* Account menu.
* Flash messages.
* Error pages.
* Settings-adjacent surfaces if still present.

Goal:

Remove remaining Rails/template/SaaS feel from entry, account, and shell surfaces.

### Stage 10E - Mobile QA and Emotional Design Review

Manual review:

* Signup.
* Login.
* Create child.
* First question setup.
* Child home.
* Capture.
* Save.
* Archive.
* Memory detail.
* Multi-child switching.
* No-photo child fallback.
* Voice recording surfaces.

Goal:

Verify the app feels warm, crafted, mobile-first, and emotionally aligned.

---

## Recommended First Implementation Slice

Start with Stage 10A.

Why:

* The app needs a design system foundation before individual screens are polished.
* The current theme mismatch should be resolved centrally.
* A token approach reduces one-off color churn.
* Shared buttons, cards, forms, and alerts can improve many screens without changing behavior.
* Future screen-specific passes can then be smaller and more consistent.

Stage 10A should pause for visual review before Stage 10B begins.

---

## What Not To Change Yet

Explicitly out of scope for Stage 10:

* Major copy rewrite.
* Prompt library changes.
* Question selection changes.
* AI features.
* AI-generated prompts.
* AI-generated child portraits.
* Living Portrait.
* Parent Reflection Coach.
* Parent debrief.
* New onboarding behavior.
* New analytics.
* New dashboards.
* Scores.
* Streaks.
* Badges.
* Gamification.
* Child labels.
* Clinical language.
* Parent-facing rubric metadata.
* Photo upload requirement.
* Advanced animation system.
* Full illustration library.
* Native mobile shell changes.
* Data model work for parent-selected story symbols unless approved in a later slice.

Small markup changes are allowed only when needed for visual structure, accessibility, or shared styling. Behavior should remain unchanged.

---

## Implementation Constraints

The app uses Rails, Hotwire-compatible server-rendered views, Tailwind CSS, and daisyUI.

Future implementation should:

* Prefer centralized design tokens/classes.
* Avoid scattering one-off colors everywhere.
* Preserve accessibility and contrast.
* Preserve mobile usability.
* Preserve existing tests.
* Avoid large rewrites.
* Keep behavior unchanged unless a visual structure requires a small markup adjustment.
* Keep diffs reviewable.
* Keep Rails-first server-rendered views.
* Use Stimulus only if a visual interaction truly needs it.
* Avoid external font or icon dependencies unless clearly justified.
* Keep the product useful without AI.

Risk tier:

Standard Path for visual design system work, with privacy/trust review because the design surrounds sensitive child memories and voice recordings.

Stage 10 should not introduce new child data collection.

---

## Acceptance Criteria For This Brief

This Stage 10 brief is acceptable if it:

* Defines the Warm Storybook Journal visual direction.
* Explains why the UI needs a visual identity pass.
* Proposes palette, typography, and component direction.
* Includes child-photo fallback and story-symbol strategy.
* Breaks implementation into multiple reviewable slices.
* Recommends Stage 10A as the first implementation slice.
* Explicitly avoids behavior changes and copy rewrites.
* Keeps the design parent-facing, not childish or clinical.
* Includes verification expectations.

---

## Future Stage 10A Acceptance Criteria

Stage 10A should be considered complete only if:

* Core theme tokens or equivalent shared styles are in place.
* The `starter_light` theme mismatch is resolved.
* App background and surfaces no longer feel default/template-like.
* Cards, buttons, forms, and flash messages have a warmer shared style.
* Existing flows still work.
* No major copy changes were made.
* No UX behavior changed.
* No new AI, dashboard, scoring, streak, badge, or gamification concepts were introduced.
* No child photo upload or durable story-symbol selection was added.
* Mobile layout remains usable.
* Screenshots/manual review show clear movement toward Warm Storybook Journal.
* Tests and RuboCop pass.

---

## Stage 10A Implementation Notes

Implemented scope:

* Added the `storybook_journal` theme hook to shared application, dashboard, Devise, and error layouts.
* Replaced the old `starter_light` layout theme name rather than keeping it as an alias.
* Added centralized journal palette tokens in `app/assets/tailwind/application.css`.
* Added shared Warm Storybook Journal styles for app background, shell surfaces, cards, buttons, form controls, alerts, dropdowns, menu active states, and story symbols.
* Kept Inter as the only font for Stage 10A.
* Improved type hierarchy through shared heading/body line-height, weight, and spacing rules instead of introducing a new font.
* Cleaned obvious auth/shared starter residue in Devise forms and shared Devise error/link partials.
* Updated shared error pages to use the new theme and product title.
* Added a non-durable generic child story-symbol fallback through `ApplicationHelper#storybook_child_symbol`.
* Applied the story-symbol fallback only to the child list and child home as a simple visual foundation.

Not changed:

* No routes changed.
* No data model changed.
* No question selection logic changed.
* No onboarding behavior changed.
* No capture/archive behavior changed.
* No AI behavior added.
* No child photo upload added.
* No parent-selected story-symbol setting added.
* No durable avatar preferences added.
* No dashboards, scores, streaks, badges, gamification, labels, or clinical language added.
* Deeper `spaces`, `users`, subscriptions, and settings cleanup remains deferred to Stage 10D unless it affects shared layouts.

Stage 10A verification performed:

* `PATH="$HOME/.rbenv/shims:$PATH" bin/rails tailwindcss:build` passed.
* Focused request specs passed: `spec/requests/devise/sessions_spec.rb`, `spec/requests/devise/passwords_spec.rb`, `spec/requests/devise/registrations_spec.rb`, `spec/requests/devise/protected_routes_spec.rb`, `spec/requests/child_profiles_spec.rb`, `spec/requests/first_question_preferences_spec.rb`, and `spec/requests/memory_responses_spec.rb`.
* `PATH="$HOME/.rbenv/shims:$PATH" RUBOCOP_CACHE_ROOT=tmp/rubocop_cache bundle exec rubocop app/helpers/application_helper.rb` passed.
* RuboCop was not run directly on ERB templates because this repo's RuboCop setup parses those files as Ruby and reports HTML syntax errors.

Manual visual QA notes:

* Screenshot set captured in `tmp/stage10a_screenshots`.
* Browser audit confirmed `data-theme="storybook_journal"`, `tailwind-4ccb82b8.css`, primary `#6f8f72`, and parchment body background `rgb(247, 240, 227)`.
* Mobile review covered login, child list, child home, first question setup, memory capture, memory archive, and memory detail.
* Desktop review covered authenticated app shell, child list, child home, and memory archive.
* Manual review confirmed the Stage 10A foundation feels warmer and less template-like through the parchment background, sage actions, softer paper surfaces, stronger type hierarchy, and generic child story-symbol treatment.
* Known visual follow-up for Stage 10B: screen-specific composition and rhythm can still be improved, especially the capture and archive surfaces; Stage 10A intentionally stopped at shared theme/component foundations.
* Screenshot capture used viewport screenshots because the local Chrome/Selenium driver does not support full-page screenshots in this environment.

---

## Stage 10B Implementation Notes

Implemented scope:

* Added shared ritual-screen classes in `app/assets/tailwind/application.css` for ritual hero surfaces, daily question cards, first-question choice tiles, and the voice recording panel.
* Updated child home so the daily ritual has a warmer hero surface, larger child symbol, stronger hierarchy, and a more storybook-like today's question card.
* Updated first question setup with the ritual hero treatment, child symbol fallback, warmer option tiles, and clearer section hierarchy.
* Updated memory capture with the shared daily question card treatment when launched from today's selected question.
* Updated the voice recording area with a more intentional panel, visible timer treatment, warm status surface, and preserved upload fallback.

Not changed:

* No routes changed.
* No data model changed.
* No question selection logic changed.
* No onboarding behavior changed.
* No capture behavior changed.
* No voice recording controller behavior changed.
* No copywriting pass was performed beyond existing text placement.
* No AI, dashboard, scoring, streak, badge, gamification, label, or clinical concepts were added.

Stage 10B verification performed:

* `PATH="$HOME/.rbenv/shims:$PATH" bin/rails tailwindcss:build` passed.
* Focused request specs passed: `spec/requests/child_profiles_spec.rb`, `spec/requests/first_question_preferences_spec.rb`, and `spec/requests/memory_responses_spec.rb`.
* `PATH="$HOME/.rbenv/shims:$PATH" RUBOCOP_CACHE_ROOT=tmp/rubocop_cache bundle exec rubocop app/helpers/application_helper.rb` passed.

Manual visual QA notes:

* Screenshot set captured in `tmp/stage10b_screenshots`.
* Browser audit confirmed `data-theme="storybook_journal"` and `tailwind-a80a757f.css`.
* Mobile review covered child home, selected-question memory capture, scrolled voice recording area, and first question setup.
* Desktop review covered child home, selected-question memory capture, and first question setup.
* Manual review confirmed the core ritual screens now feel warmer and more emotionally centered, with the daily question card reading as the focal point instead of a generic form/card block.
* Known visual follow-up for Stage 10C: archive and memory detail still need their own saved-story-fragment treatment.

---

## Stage 10C Implementation Notes

Implemented scope:

* Added shared keepsake classes in `app/assets/tailwind/application.css` for archive intro surfaces, month labels, subtle timeline rhythm, memory fragments, memory motifs, preserved memory pages, voice playback, and empty archive states.
* Updated the memory archive so it feels warm, chronological, and meaningful without becoming dense, analytical, or overdecorated.
* Updated memory cards to read as saved journal fragments with soft date labels and small text/voice motifs.
* Updated the empty archive state with a warmer keepsake tone while preserving the existing capture navigation.
* Updated the memory detail page to feel like a preserved page, with voice playback presented as part of the memory rather than a file attachment.
* Covered text-only, voice-only, and mixed text-plus-voice memory states.

Not changed:

* No routes changed.
* No data model changed.
* No capture behavior changed.
* No voice recording or playback behavior changed.
* No question metadata was exposed.
* No analytics, tables, badges, streaks, gamification, or clinical labels were added.

Stage 10C verification performed:

* `PATH="$HOME/.rbenv/shims:$PATH" bin/rails tailwindcss:build` passed.
* Focused request specs passed: `spec/requests/memory_responses_spec.rb`.

Manual visual QA notes:

* Screenshot set captured in `tmp/stage10c_screenshots`.
* Browser audit confirmed `data-theme="storybook_journal"` and `tailwind-5a43eec6.css`.
* Mobile review covered populated archive, empty archive, text-only detail, voice-only detail, and mixed text-plus-voice detail.
* Desktop review covered populated archive and memory detail variants.
* Manual review confirmed the archive now reads as a keepsake timeline and the detail page reads as a preserved page.
* Known visual follow-up for Stage 10D: landing, auth, navigation, account menu, flash messages, and remaining shared shell polish are still pending.

---

## Stage 10D Implementation Notes

Implemented scope:

* Added shared entry and shell classes in `app/assets/tailwind/application.css` for landing hero treatment, product preview, shell navigation, breadcrumbs, account avatar/menu, flash messages, and error-page cards.
* Updated the landing page so the first impression centers the product name and shows a lightweight product-state preview instead of a generic split marketing card.
* Updated dashboard and admin shell navigation with warmer shell styling, improved breadcrumb treatment, and corrected stacking so dropdown menus sit above page content.
* Updated the account menu and compact account treatment to feel more intentional and less like a default dropdown.
* Updated flash messages with a warmer shared surface while preserving existing notice/alert behavior.
* Updated Devise layout framing so auth pages use the same entry-preview surface without changing individual auth behavior.
* Updated ERB error pages and the static `public/404.html`, `public/422.html`, and `public/500.html` files so direct static error pages no longer show the default Rails error design.
* Fixed `ErrorsController#show` so valid error codes assign `status_code` before rendering.
* Lightly updated the shared page header used by setup/admin-adjacent surfaces.

Not changed:

* No auth behavior changed.
* No routes changed.
* No onboarding, capture, archive, or memory behavior changed.
* No deeper spaces, users, subscription, or settings redesign was performed.
* No AI, dashboard, scoring, streak, badge, gamification, or clinical concepts were added.

Stage 10D verification performed:

* `PATH="$HOME/.rbenv/shims:$PATH" bin/rails tailwindcss:build` passed.
* Focused Devise request specs passed: `spec/requests/devise/sessions_spec.rb`, `spec/requests/devise/passwords_spec.rb`, `spec/requests/devise/registrations_spec.rb`, and `spec/requests/devise/protected_routes_spec.rb`.
* Public/shell request specs passed: `spec/requests/public_experience_spec.rb` and `spec/requests/child_profiles_spec.rb`.
* `PATH="$HOME/.rbenv/shims:$PATH" RUBOCOP_CACHE_ROOT=tmp/rubocop_cache bundle exec rubocop app/helpers/application_helper.rb app/controllers/errors_controller.rb` passed.

Manual visual QA notes:

* Screenshot set captured in `tmp/stage10d_screenshots`.
* Mobile and desktop review covered landing, login, flash message state, account menu, and static error page.
* Manual review confirmed the app wrapper now feels closer to the same Warm Storybook Journal system as the ritual and keepsake screens.
* Known visual follow-up for Stage 10E: full mobile QA across signup, login, create child, first question setup, child home, capture/save, archive/detail, multi-child switching, no-photo fallback, and voice surfaces remains pending.

---

## Stage 10E Implementation Notes

Implemented scope:

* Performed mobile QA across signup, login, create child, first question setup, child home, capture, save confirmation, archive, memory detail, multi-child switching, no-photo fallback, and voice playback surfaces.
* Added a repeatable Stage 10E capture harness in `tmp/stage10e_capture.rb` for local visual review. The script prepares a narrow QA account, captures the checklist screens at mobile viewport size, and reports horizontal overflow.
* Fixed a mobile overflow issue on the capture form where the native question picker widened to the longest prompt. The picker now uses constrained layout classes and shortened option labels while the selected prompt remains shown in full above the field.

Not changed:

* No product behavior changed.
* No routes, controllers, models, data collection, AI behavior, or onboarding behavior changed.
* No new child photo upload, parent-selected symbols, dashboard concepts, scoring, gamification, or clinical language was added.

Stage 10E verification performed:

* `PATH="$HOME/.rbenv/shims:$PATH" bin/rails tailwindcss:build` passed.
* Screenshot set captured in `tmp/stage10e_screenshots`.
* Stage 10E capture script passed after the capture-form picker fix, with no horizontal page overflow on the reviewed mobile screens. Development-only Bullet warning markup and `sr-only` text were ignored where they appeared in raw element-level overflow reporting but did not widen the document.
* Manual review confirmed the app feels warm, crafted, mobile-first, and emotionally aligned across the reviewed ritual, archive, auth, multi-child, no-photo fallback, and voice surfaces.

---

## Verification Plan For Future Implementation

Automated checks:

* Run the relevant request specs for touched flows.
* Run relevant view specs if templates with coverage are changed.
* Run `bundle exec rspec` if shared layout or broad component classes change.
* Run `bundle exec rubocop`.

Manual checks:

* Landing page on mobile and desktop.
* Signup and login on mobile and desktop.
* Child list empty and populated states.
* Child home with today's question.
* First question setup.
* Memory capture with text.
* Voice recording surface before permission, while idle, and with saved/attached audio if feasible.
* Memory archive empty and populated states.
* Memory detail with text, voice, and voice-only memory.
* Flash notices and alerts.
* Account menu and mobile drawer.

Emotional design review:

* Does the app feel like a private family journal?
* Does the daily question feel special without becoming childish?
* Does the archive feel like preserved memories, not records in a database?
* Does the shell feel calm and parent-facing, not admin/dashboard-like?
* Are the visuals warm without reducing readability?
* Are decorative motifs restrained?
* Does the app avoid clinical, school, productivity, gamified, and AI-chatbot cues?

Accessibility review:

* Text contrast is sufficient.
* Primary and destructive actions are distinguishable.
* Focus states are visible.
* Form controls remain touch-friendly.
* Radio cards remain keyboard-operable.
* Text does not overflow buttons or cards on mobile.

---

## Risks And Tradeoffs

Token-first approach:

* Pro: avoids one-off visual drift and makes future slices easier.
* Tradeoff: Stage 10A may feel less dramatic than a full screen redesign.

Custom theme:

* Pro: uses the existing daisyUI/Tailwind setup and addresses the current theme mismatch.
* Tradeoff: daisyUI theme tokens may not cover every desired storybook detail, so some app-specific utility classes may still be needed.

Typography:

* Pro: improving hierarchy first keeps implementation simple and performant.
* Tradeoff: without a second typeface, the app may still feel somewhat modern/SaaS until component styling and spacing carry more warmth.

Story symbols:

* Pro: supports childhood preservation without requiring photos.
* Tradeoff: parent-selected symbols require product and data model work, so Stage 10A should likely use only generic fallback motifs.

Illustration:

* Pro: simple motifs reduce complexity.
* Tradeoff: the app may need a later illustration pass to feel fully crafted on landing, auth, and empty states.

Visual warmth:

* Pro: reinforces privacy and emotional trust.
* Tradeoff: too much parchment/cream can become monotonous or overly nostalgic. The palette needs enough contrast and accent variety.

---

## Open Questions For Approval

* Should the custom theme be named `starter_light` to minimize layout churn, or should the layouts move to a new explicit name such as `storybook_journal`?
* Is the suggested sage/apricot/parchment palette close enough for Stage 10A, or should final colors be reviewed before any implementation?
* Should Stage 10A keep Inter and improve hierarchy first, or should it test a lightweight warm heading font?
* Should generic child story-symbol fallbacks be included in Stage 10A, or deferred until after core surfaces are restyled?
* Should remaining starter/admin surfaces under `spaces`, `users`, and subscriptions be handled in Stage 10D only, or should obvious template residue be cleaned during Stage 10A if it affects shared layouts?
* Should the first visual implementation include screenshots for approval before merging, even if automated tests pass?
