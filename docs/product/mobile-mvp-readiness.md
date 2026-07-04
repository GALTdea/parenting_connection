# Mobile MVP Readiness Brief

Status: Ready for feature brief breakdown

Date: July 3, 2026

Owner: Product and engineering

Related docs:

- `docs/product/mvp-product-goal.md`
- `docs/product/product-principles.md`
- `docs/product/strategy-2026.md`
- `docs/architecture/mobile-strategy.md`
- `docs/features/_constraints.md`
- `docs/features/active/voice-recordings-stage-4.md`
- `docs/features/active/ux-ui-emotional-experience-audit-stage-5.md`
- `docs/features/active/first-question-setup-stage-9.md`

---

## Purpose

This brief defines what must be true before treating the app as a credible Mobile MVP.

The goal is to make the core parent-child ritual work beautifully through a responsive Rails + Hotwire app wrapped for iOS and Android. Mobile is not a later channel; it is part of the MVP product surface.

Mobile MVP should answer:

Can a parent open the iOS or Android app, choose a child, answer today's question, save text or voice, and revisit memories with low friction and emotional reward?

---

## Recommendation

Ship the Mobile MVP as a responsive Rails + Hotwire app with iOS and Android wrappers.

Do not rewrite the product as a SPA or build separate native feature implementations unless wrapper constraints force a narrow native bridge. The Rails app should remain the shared product surface, and the wrappers should make that experience feel credible on iOS and Android.

Recommended sequence:

1. Mobile web readiness pass for the shared Rails/Hotwire screens.
2. Mobile platform foundation for iOS and Android.
3. iOS and Android wrapper implementation.
4. Real-device MVP behavior testing inside the completed wrappers.
5. PWA polish only if it supports development or fallback use; it is not the MVP mobile surface.

This keeps the app aligned with the existing architecture direction:

- Server-rendered Rails views.
- Meaningful URLs.
- Turbo-compatible navigation.
- Small Stimulus controllers for focused interactions.
- Responsive screens that map cleanly to native stacks or tabs.
- Wrapper behavior that preserves the same product loop on iOS and Android.

---

## Brief Role

This is an umbrella readiness brief. It should guide the Mobile MVP track, define boundaries, and identify the feature briefs required before implementation.

Do not implement directly from this document when the work crosses architecture, UX, wrapper behavior, permissions, or release verification. Break those areas into focused feature briefs with their own acceptance criteria.

Expected feature briefs:

- Mobile Platform Foundation.
- Mobile Navigation Strategy.
- Mobile Ritual UX Polish.
- Mobile Auth And Session Behavior.
- Voice Reliability In Wrappers.
- Mobile Release Verification.

---

## Wrapper Philosophy

The wrappers should remain as thin as practical.

Product behavior belongs in the Rails application unless a clear platform capability requires native implementation. When native code is needed, add the smallest bridge that supports the product loop without creating a second product codebase.

Use native code for platform responsibilities such as:

- App shell.
- Navigation container.
- Session and app lifecycle handling.
- Microphone permissions.
- Upload and file access constraints.
- Deep links when needed.
- Store packaging and signing.

Avoid native code for:

- Core product workflows.
- Memory archive behavior.
- Daily question selection.
- Child profile logic.
- Copy, prompts, and product rules.
- AI behavior.

---

## Mobile MVP Definition

The Mobile MVP includes the smallest phone-first version of the private memory ritual, available in both iOS and Android wrappers:

1. Parent can open the installed wrapper app.
2. Parent can sign up, sign in, and return later with a durable session.
3. Parent can create or select a child.
4. Parent lands on a child ritual home that leads with today's question.
5. Parent can save a memory with text, voice, or both.
6. Parent can revisit recent memories and the full archive.
7. Parent can open an individual memory and play saved audio when present.
8. Parent can recover from validation errors, denied microphone permission, upload failures, and interrupted navigation without losing trust.

Mobile MVP success means the experience feels like a quiet daily ritual in a real mobile app, not a desktop CRUD app squeezed onto a phone or a browser page merely packaged in a shell.

---

## Current Readiness Assessment

Overall readiness: Yellow.

The app has the core Rails foundation and much of the mobile product shape in place. The next work should be a focused mobile readiness pass followed by iOS and Android platform foundation work. Product validation with external users should occur primarily through the wrappers, because wrapper navigation, sessions, microphone permissions, uploads, and playback are part of the intended MVP experience.

Development testing can and should still happen continuously in desktop browsers, mobile viewports, and mobile browsers while the wrappers are being built.

### Green

- Core domain loop exists: parent account, child profile, daily question, memory response, archive, memory detail.
- Child home now leads with today's conversation and today's question.
- Profile controls are lower priority on the child page.
- Capture and archive views use responsive layout classes and phone-friendly full-width actions.
- Voice recording is parent-initiated, optional, and attached to the memory.
- Voice playback uses a private, child-scoped application route rather than default public blob URLs.
- Product principles and AI/privacy guardrails are documented.
- `docs/architecture/mobile-strategy.md` sets the Rails + Hotwire shared-surface direction.

### Yellow

- iOS and Android wrappers have not been implemented yet.
- Real-device wrapper verification is incomplete.
- Voice recording depends on microphone behavior that varies between web views, iOS, Android, and browser fallback paths.
- The dashboard shell is simple and responsive, but it is not yet a deliberately mobile navigation model.
- The child list still reads partly like profile management instead of ritual entry.
- The capture form has a strong voice panel, but text capture should be explicitly checked for equal prominence and ease.
- PWA files exist as Rails stubs, but PWA is not the primary MVP mobile surface.
- Public entry and authentication surfaces may still carry starter-app residue depending on the latest Stage 5 implementation state.
- Wrapper release criteria are not yet centralized in one checklist.

### Red

- Do not call the product Mobile MVP ready until iOS and Android wrappers are implemented.
- Do not launch voice recording publicly until recording, upload, playback, and permission-denial states are verified inside the iOS and Android wrappers.
- Do not rely on browser recording assumptions without verifying wrapper behavior.
- Do not add notifications, streaks, analytics, AI summaries, sharing, or native-only features to the Mobile MVP readiness pass.
- Do not send voice recordings, transcripts, prompts, or memory text to third-party AI services as part of this mobile pass.

---

## Mobile Platform Foundation

The MVP mobile effort is not only packaging the Rails app. It establishes durable mobile platform assets that will become part of the product.

The platform foundation includes:

- iOS project.
- Android project.
- Build process.
- Local development workflow.
- Signing and provisioning.
- App identifiers and configuration.
- Deployment path for TestFlight and Android internal testing.
- App Store and Play Store submission readiness when appropriate.
- Wrapper navigation conventions.
- Deep link and external link policy.
- Permission handling.
- App lifecycle behavior.

This work should be treated as a first-class feature track because later mobile features will depend on it.

---

## Mobile Navigation Strategy

Navigation is a product and architecture decision, not only a wrapper detail.

The first wrapper implementation should preserve URL-based routing and avoid duplicating product behavior in native screens. Native navigation may be introduced where it improves the installed app experience, but it should remain consistent across iOS, Android, and web.

Open decisions for the Mobile Platform Foundation brief:

- Should the wrapper use native bottom tabs, a native stack, or mostly Turbo-driven navigation?
- Should primary destinations be Today's Question, Children, Archive, and Settings, or should the child ritual home remain the main hub?
- Should every child page push as a native screen, or should child navigation remain inside Turbo?
- How should archive and memory detail pages appear in the native stack?
- Which links should stay inside the app, and which should open externally?
- How should account, settings, password reset, and sign-out behave in wrappers?

Navigation requirements:

- Preserve meaningful Rails URLs.
- Keep web and wrapper routes conceptually aligned.
- Avoid divergent navigation between iOS and Android.
- Avoid native-only product flows unless a platform capability requires them.
- Keep the parent close to the daily ritual.

---

## Expected Native Bridges

The wrappers should start thin, but the brief should acknowledge that some native bridges may be required.

Expected for MVP:

- Microphone permission handling.
- App lifecycle handling for recording, upload, and session continuity.
- Deep link handling if needed for auth or app routing.
- External link handling.
- File picker or upload support if direct recording fallback requires it.

Expected post-MVP:

- Push notifications for reminders.
- Native share sheet.
- Offline capture support.
- Background upload or retry behavior.
- More advanced media capture controls if browser/web-view APIs are insufficient.

Each bridge should be justified by a platform need. If Rails and Hotwire can deliver the same product behavior well, keep the behavior in Rails.

---

## Primary Mobile Flows

These are the release-critical paths.

### Returning Parent

1. Parent opens the iOS or Android wrapper app.
2. Parent signs in if needed.
3. Parent sees child list or last relevant child entry point.
4. Parent opens a child.
5. Parent sees today's question and primary capture action without hunting.

Readiness bar:

- The first meaningful action is obvious.
- The parent does not have to interpret account, profile, or admin language before reaching the ritual.
- Navigation works with wrapper navigation, thumb-friendly targets, and no hover-only behavior.

### First-Time Parent

1. Parent signs up.
2. Parent creates a child with minimal data.
3. Parent optionally completes First Question Setup when enabled.
4. Parent reaches the first daily question.
5. Parent saves the first memory.

Readiness bar:

- Setup feels light, private, and skippable.
- Child data collection stays minimal.
- First Question Setup collects conversation preferences, not child traits.
- The first saved memory has a warm confirmation and clear next step.

### Capture Text Memory

1. Parent opens today's question.
2. Parent reads the prompt.
3. Parent writes the child's response or a parent note.
4. Parent saves.
5. Parent lands somewhere that makes the saved memory feel preserved.

Readiness bar:

- Text entry is comfortable on phone keyboards.
- Validation errors preserve input.
- Save/cancel actions are clear and thumb-friendly.
- The saved state feels like a memory moment, not a database submit.

### Capture Voice Memory

1. Parent opens today's question.
2. Parent starts recording intentionally.
3. The app requests microphone permission through the relevant wrapper or web-view path.
4. Parent stops recording.
5. Parent previews or removes before save.
6. Parent saves the memory.
7. Parent can later play the audio from the private memory detail page.

Readiness bar:

- Permission denied, unavailable recording capability, and upload failure states keep the parent in the flow.
- Text already entered is not discarded when recording fails.
- The fallback path appears only as needed or feels secondary when native/web-view recording works.
- Audio playback works inside both wrappers.

### Revisit Memories

1. Parent opens recent memories from the child home.
2. Parent opens the full archive.
3. Parent opens a memory detail page.
4. Parent returns to child home or captures another memory.

Readiness bar:

- Archive reads like memories, not analytics.
- Chronological grouping remains easy to scan.
- Voice cues are visible without making audio feel like a separate media library.
- Empty states stay gentle and action-oriented.

---

## In Scope For Mobile MVP Readiness

- Responsive layout audit of authenticated parent flows.
- Phone-first hierarchy for child list, child home, capture, archive, and memory detail.
- Mobile-safe copy pass for starter, admin, and validation language.
- Touch target and spacing pass for buttons, links, menus, voice controls, and audio playback.
- iOS wrapper implementation.
- Android wrapper implementation.
- Wrapper navigation model for the core parent ritual.
- Wrapper auth/session behavior.
- Wrapper microphone permission behavior.
- Wrapper upload and audio playback behavior.
- Browser or file-upload fallback behavior for unavailable recording.
- Basic PWA review only as a fallback or development convenience.
- Documentation of remaining native-wrapper limitations.
- Automated request/model coverage for any behavior changed during readiness work.

---

## Out Of Scope

- Push notifications.
- Offline capture.
- Background recording.
- Recording while the app is closed.
- Transcription.
- AI summaries or reflection letters.
- AI-generated prompts.
- Sharing, public links, exports, or multi-household permissions.
- Streaks, badges, analytics dashboards, scores, labels, graphs, or rankings.
- Billing or subscriptions.

---

## Feature Brief Breakdown

Before implementation, break this umbrella brief into smaller feature briefs.

### Mobile Platform Foundation

Define wrapper technology, repo structure, iOS and Android project setup, build/deploy path, signing, local development, app configuration, and minimum native bridge policy.

### Mobile Navigation Strategy

Define the wrapper navigation model, tab/stack decisions, URL handling, external links, deep links, account/settings behavior, and how the child ritual maps into native navigation.

### Mobile Ritual UX Polish

Define the mobile-first shape of child list, child home, capture, archive, memory detail, empty states, validation errors, and copy.

### Mobile Auth And Session Behavior

Define sign up, sign in, password reset, session persistence, app close/reopen behavior, logout, expired sessions, and auth links inside wrappers.

### Voice Reliability In Wrappers

Define microphone permissions, recording interruption behavior, app backgrounding, upload failure handling, playback, file size/duration limits, fallback behavior, and device verification. This should be treated as one of the highest-risk Mobile MVP briefs.

### Mobile Release Verification

Define the test matrix, device requirements, manual checklist, beta gate, release blockers, and handoff format.

---

## Product Requirements

Mobile MVP must preserve the product promise:

- Conversation over administration.
- Memory over data entry.
- Parent control over automation.
- Privacy over growth mechanics.
- Gentle reflection over evaluation.

Every mobile screen should pass this quick test:

If a tired parent opens this with one hand at the end of the day, can they understand what to do next without feeling managed, judged, or asked to perform?

---

## Design Requirements

Use the existing warm storybook/journal direction, but keep the mobile UI practical.

Required:

- Primary action visible without scrolling on child home for common phone heights when today's question exists.
- Full-width primary actions on narrow screens.
- No hover-only controls.
- Minimum comfortable touch targets for buttons and menu triggers.
- Breadcrumbs must not crowd the top bar on narrow screens.
- Forms must keep labels, help text, errors, and controls visually connected.
- Long child names, long prompts, and long memory text must wrap cleanly.
- Audio controls must fit within the viewport.
- Destructive profile actions must stay lower priority than ritual actions.

Avoid:

- Dashboard-style summaries.
- Dense cards within cards.
- Marketing-style sections inside authenticated flows.
- Profile management as the first mobile impression after opening a child.
- Copy that suggests assessment, tracking, scoring, or diagnosis.

---

## Technical Requirements

Mobile MVP should continue to use the existing Rails-first stack.

Required:

- Keep routes meaningful and server-rendered.
- Keep capture, archive, and detail views Hotwire-compatible.
- Use Stimulus only for the voice recorder and similarly focused interactions.
- Add native wrapper code for iOS and Android as part of the MVP mobile surface.
- Keep wrapper-specific native code thin and focused on app shell, navigation, permissions, and platform integration.
- Keep authenticated voice playback behind application authorization.
- Preserve entered text when recording fails or validation fails.
- Keep file upload limits enforced server-side.
- Ensure production storage is durable before public voice recording launch.
- Avoid logging sensitive memory text, recording URLs, transcripts, prompts, or generated summaries.

Do not introduce:

- Client-side routing as the source of truth.
- A separate mobile API solely for the MVP web flow.
- Divergent native-only implementations of the core product loop.
- Third-party audio or AI processing in this readiness pass.

---

## Release Blockers

Do not call the app Mobile MVP ready until all blockers are cleared:

- Parent can complete the primary loop in the iOS wrapper.
- Parent can complete the primary loop in the Android wrapper.
- Wrapper sessions persist as expected.
- Wrapper back/close/navigation behavior does not strand the parent.
- Voice recording permission denied state is tested and understandable.
- Voice recording unavailable fallback is tested or explicitly disabled with clear copy in wrappers.
- Audio upload and playback work in both wrappers.
- Validation errors preserve text and do not break layout.
- Child/profile authorization specs pass after any readiness changes.
- Sensitive voice playback remains authorized and child-scoped.
- Public/auth pages no longer present as a generic Rails starter experience.
- A manual mobile release checklist is completed and saved in the handoff.

---

## Acceptance Criteria

Mobile MVP readiness is complete when:

- A returning parent can open a child and reach today's capture action within one or two taps.
- A new parent can create a child and save the first memory without needing desktop layout.
- Text-only memory capture works cleanly on phone widths.
- iOS and Android wrappers exist and support the primary ritual.
- Voice memory capture works or degrades gracefully inside the wrappers.
- Archive and memory detail pages are readable and useful on phone widths.
- User-facing language stays warm, private, and non-clinical.
- No new AI, sharing, scoring, public URL, or divergent native-only product behavior is introduced.
- Automated tests pass for changed behavior.
- Manual wrapper verification results are documented.

---

## Verification Plan

Automated:

- Run the relevant request/model specs for changed flows.
- Run the full request suite if navigation, authorization, or memory response behavior changes.
- Run RuboCop for touched Ruby files.

Manual desktop sanity:

- Sign up.
- Sign in.
- Create child.
- Open child home.
- Save text memory.
- Save voice memory where supported.
- Open archive.
- Open memory detail.
- Sign out and confirm private pages require authentication.

Manual mobile viewport:

- Check 375 x 667.
- Check 390 x 844.
- Check 430 x 932.
- Check long child name.
- Check long daily question.
- Check long memory text.
- Check validation errors.
- Check account menu.
- Check breadcrumb/top bar behavior.

Real-device mobile web sanity:

- Current iOS Safari.
- Current Android Chrome.
- Desktop Chrome as control.
- Desktop Safari as control.

Wrapper verification:

- Install/open iOS wrapper.
- Install/open Android wrapper.
- Sign up and sign in.
- Confirm session persistence after app close/reopen.
- Confirm native back/navigation behavior.
- Confirm links stay inside the app where appropriate.
- Confirm microphone permission prompt and denied state.
- Confirm uploads complete.
- Confirm audio playback works.

Voice-specific:

- Permission granted.
- Permission denied.
- Recording stopped and previewed.
- Recording removed before save.
- Audio-only memory saved.
- Text plus audio memory saved.
- Oversized or invalid audio rejected.
- Playback from private detail page.
- Unauthorized playback blocked.

---

## Implementation Plan

### Phase 1 - Readiness Audit

- Walk the critical flows at mobile viewport widths.
- Capture issues by screen: auth, child list, child home, capture, archive, detail, account menu.
- Mark each issue as blocker, should-fix, or post-MVP.

### Phase 2 - Mobile Ritual Polish

- Prioritize today's question and capture on child-facing screens.
- Make child list cards lead toward the ritual.
- Improve save/empty/error copy where it still feels mechanical.
- Tighten mobile spacing, wrapping, and touch targets.

### Phase 3 - Mobile Platform Foundation

- Implement the iOS wrapper.
- Implement the Android wrapper.
- Establish build, signing, and deployment workflow.
- Configure wrapper navigation for the core ritual.
- Handle auth/session persistence.
- Handle microphone permission behavior.
- Handle upload and playback constraints.

### Phase 4 - Voice And Wrapper Verification

- Verify recording behavior inside both wrappers.
- Confirm fallback behavior.
- Confirm authorized playback.
- Document wrapper and browser limitations.

### Phase 5 - PWA Fallback Review

- Review manifest, icon, theme color, and install behavior.
- Decide whether PWA polish is valuable as fallback or development support.

### Phase 6 - Release Decision

- Complete the release blocker checklist.
- Record verification results.
- Decide whether the wrapper-backed app is Mobile MVP ready or should remain in beta.

---

## Open Questions

- Should the app remember the last active child after sign-in, or is the child list sufficient for MVP?
- Should the bottom of the child home include a lightweight child switcher for multi-child parents, or should that wait?
- Should First Question Setup appear before or after the parent first reaches the child home on mobile?
- What is the minimum production storage setup required before enabling voice recording for real users?
- Should voice recording launch behind a feature flag until real-device confidence is high?
- Which wrapper framework/version should be used for the MVP implementation?
- How much native navigation should be introduced in the first wrapper slice?
- Should PWA install prompts be ignored, quietly supported, or removed from the MVP conversation?

---

## Likely Stage Sequence

This brief does not assign final stage numbers, but the mobile work should probably progress in this order:

1. Mobile Ritual UX Polish.
2. Mobile Platform Foundation.
3. Mobile Navigation Strategy.
4. Voice Reliability In Wrappers.
5. Closed Beta On iOS And Android.
6. Post-MVP Push Notifications And Daily Reminder Ritual.

Payments, subscriptions, and broader production launch planning should remain separate from the Mobile MVP readiness track unless they become a release dependency.

---

## Decision

Proceed with mobile web readiness and iOS/Android wrappers as one MVP mobile track.

The product is close enough to begin a focused Mobile MVP pass, but the MVP is not complete until the iOS and Android wrappers exist. The highest leverage next step is to make the existing Rails/Hotwire experience excellent on phones, implement thin wrappers around that shared surface, verify voice behavior inside the wrappers, and keep the MVP loop narrow.
