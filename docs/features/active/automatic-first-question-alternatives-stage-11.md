# Automatic First Question Alternatives - Stage 11

Status

Approved for implementation from product discussion on July 2, 2026.

---

Parent Documents

This brief is governed by:

* `docs/AGENTS.md`
* `docs/product/mvp-product-goal.md`
* `docs/product/product-principles.md`
* `docs/features/_constraints.md`
* `docs/features/active/question-quality-engine-ai-prompt-craft-stage-8.md`
* `docs/features/active/first-question-setup-stage-9.md`
* `docs/features/active/visual-identity-warm-storybook-journal-design-system-stage-10.md`
* `docs/product/conversation-intelligence-architecture.md`
* `docs/process/ai-dev-flow.md`
* `docs/process/verification.md`

Stage 11 revises the Stage 9 first-question setup decision. Instead of asking the parent to choose first-question preferences during onboarding, the app should choose the first question automatically and keep the parent moving into the daily ritual.

---

User Problem

A parent who just created a child profile is ready to begin. Asking them to choose the style and depth of the first question adds setup friction before the app has earned trust or shown the value of the ritual.

The parent still needs a graceful escape if the automatic first question does not fit the moment.

---

Product Intent

The first session should feel guided, low-friction, and parent-controlled.

The app should:

* Choose a safe, approved, age-aware first question automatically.
* Redirect newly created child profiles directly to the child home.
* Offer a quiet "Try another question" action near the selected question.
* Show only a small set of curated alternatives, not a prompt marketplace.
* Preserve the selected-question capture flow and memory prompt snapshots.
* Avoid collecting first-question setup preferences by default.

This supports the product formula:

Conversation -> Connection -> Understanding -> Memory -> Legacy

---

Risk Tier

Use the Standard Path with High-Risk privacy and child-data review.

The change reduces child-scoped setup data collection and does not add AI calls, generated prompts, provider behavior, voice behavior, export, sharing, scoring, labels, or clinical claims.

Privacy posture:

* No new child data should be collected.
* Alternative choices should use existing approved curated prompts.
* Prompt selection should not become parent-facing analysis of the child.
* Saved memory `prompt_snapshot` remains the source of truth for what was answered.

---

In Scope

* Redirect child creation to the child home instead of first-question setup.
* Add a quiet "Try another question" link near today's question.
* Add a child-scoped alternative question page.
* Show up to three approved, active, age-aware alternatives.
* Let the parent select one alternative for today's `DailyQuestionSelection`.
* Return to the child home after selection.
* Preserve authorization boundaries.
* Update tests and docs.

---

Out Of Scope

* AI-generated questions.
* AI-assisted personalization.
* Prompt search, prompt browsing, categories, filters, or a marketplace.
* Collecting first-question style, depth, topic, interests, child traits, challenges, diagnoses, or parent goals.
* Editing durable child conversation preferences.
* Scoring, ranking, or explaining why a prompt is best for the child.
* Replacing saved memory prompt snapshots.
* Notification or streak behavior.

---

User Flow

1. Parent creates a child profile.
2. App redirects to the child home.
3. Child home creates or shows today's stable selected question.
4. Parent can answer today's question.
5. Parent can also choose "Try another question."
6. App shows up to three curated alternatives.
7. Parent selects one alternative.
8. App updates today's selected question and returns to the child home.
9. Capture uses the updated selected question.

The "Try another question" link should be available but visually secondary. It should live close to the question, not as a prominent onboarding step.

---

Alternative Selection Rules

Alternatives should:

* Use `DailyQuestion.approved_for_selection`.
* Prefer age-eligible prompts.
* Exclude today's current selected question.
* Prefer low-pressure prompts for first-session and daily ritual use.
* Prefer variety across question family and conversation goal when possible.
* Avoid deep prompts and relationship-heavy prompts for younger children when alternatives exist.
* Fall back quietly to fewer than three options if the library is small.

Selecting an alternative should:

* Update today's existing `DailyQuestionSelection`.
* Snapshot the chosen prompt into `presented_prompt`.
* Keep `source_type` internal and non-parent-facing.
* Leave saved `MemoryResponse.prompt_snapshot` values unchanged.

---

UI Notes

Child home:

* Place "Try another question" as a quiet text link near the current prompt.
* Keep "Answer today's question" as the primary action.
* Avoid wording that implies the app got the question wrong.

Alternative page:

* Heading: "Choose another question"
* Supporting copy should be calm and short.
* Show up to three touch-friendly question options.
* Include a clear way back to the child home.
* Do not expose internal metadata such as question family, depth, category, quality score, or selection reasoning.

---

Data Model Notes

No new data model is required.

The existing `DailyQuestionSelection` record remains the daily source of truth for the selected question. Stage 11 should not create durable first-question setup preferences in the default path.

Existing `FirstQuestionPreference` records and `first_question_setup` source values may remain for backward compatibility unless a later cleanup migration explicitly removes them.

---

AI Behavior Notes

No AI behavior is introduced or changed.

All alternatives come from the approved curated prompt library.

---

Privacy And Child Data Notes

This change reduces setup data collection.

No first-question style, depth, interests, traits, struggles, goals, or parent-authored child descriptions should be collected in the default onboarding path.

The alternative page should not present prompt options as an assessment of the child.

---

Acceptance Criteria

* Creating a child redirects to the child home.
* Child home automatically shows today's selected question when approved prompts exist.
* Child home includes a quiet "Try another question" link near the prompt.
* The alternative page renders up to three approved alternatives.
* Another user's child alternative page is not accessible.
* Selecting an alternative updates today's selected question and `presented_prompt`.
* Selecting an alternative excludes inactive or unapproved prompts.
* Capture flow uses the updated selected question.
* Saved memory prompt snapshots remain stable.
* No default onboarding route asks for first-question style or depth.

---

Verification Plan

Run focused request and service specs:

* `bundle exec rspec spec/requests/child_profiles_spec.rb spec/requests/daily_question_alternatives_spec.rb spec/services/daily_question_alternative_selector_spec.rb spec/requests/memory_responses_spec.rb`

Run focused lint:

* `bundle exec rubocop app/controllers/child_profiles_controller.rb app/controllers/daily_question_alternatives_controller.rb app/services/daily_question_alternative_selector.rb spec/requests/child_profiles_spec.rb spec/requests/daily_question_alternatives_spec.rb spec/services/daily_question_alternative_selector_spec.rb`

Manual check:

* Child creation redirects to child home.
* Child home prompt and "Try another question" render cleanly on mobile width.
* Alternative page has three or fewer options, no metadata, and returns to child home after selection.

---

Challenge Note

The broader version would keep first-question setup and add an alternative picker, but that preserves unnecessary onboarding configuration. The smaller and clearer product move is to remove the setup detour from the main flow and offer alternatives only after the app has made a concrete suggestion.
