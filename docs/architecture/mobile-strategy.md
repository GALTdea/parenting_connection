# Mobile Strategy

The MVP includes a responsive Rails + Hotwire web app and iOS/Android wrappers.

## Direction

- Build responsive Rails views as the shared product surface.
- Use Turbo navigation and frames where they improve flow.
- Use Stimulus for focused client-side interactions.
- Keep screens compatible with native navigation patterns.
- Implement iOS and Android wrappers as part of the MVP mobile capability.
- Treat wrapper-complete behavior as the point where mobile MVP testing becomes meaningful.

## Mobile Product Context

Parents may use the app in short, interrupted moments. The mobile experience should make it easy to:

- Open the app quickly.
- Pick a child profile.
- Answer a daily question.
- Record a thought or voice note.
- Revisit recent memories.

## Hotwire Native Compatibility

To support the wrapper path:

- Avoid SPA-only routing assumptions.
- Keep URLs meaningful.
- Prefer server-rendered screens.
- Avoid hover-only UI.
- Keep forms simple and resilient.
- Design navigation that can map to native tabs or stacks.

## Wrapper Philosophy

Keep wrappers as thin as practical. Product behavior belongs in the Rails application unless a platform capability requires native implementation.

Native code should focus on:

- App shell
- Navigation container
- Session and app lifecycle handling
- Microphone permissions
- Upload and file access constraints
- Deep links when needed
- Store packaging and signing

Avoid duplicating core product workflows, daily question logic, memory archive behavior, copy, prompts, product rules, or AI behavior in native code.

## Voice Recording Considerations

Voice recordings are part of the MVP, but implementation needs a dedicated brief because recordings affect:

- Browser and native permissions
- Storage
- Playback
- Transcription
- Privacy
- Deletion
- Offline or interrupted recording behavior

Do not release recording in the wrappers until those constraints are documented and verified on target devices.

## Mobile Verification

For user-facing flows:

- Check common phone viewport widths.
- Confirm touch targets are comfortable.
- Confirm form errors are visible without layout breakage.
- Confirm primary actions remain obvious.
- Confirm the flow does not depend on desktop hover behavior.
