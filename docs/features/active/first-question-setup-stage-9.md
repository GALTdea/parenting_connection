# First Question Setup - Stage 9

Status

Implemented as the smallest approved Stage 9 slice.

---

Parent Documents

This brief is governed by:

* `docs/product/conversation-intelligence-architecture.md`
* `docs/product/product-principles.md`
* `docs/product/mvp-product-goal.md`
* `docs/features/_constraints.md`
* `docs/features/active/question-quality-engine-ai-prompt-craft-stage-8.md`

Stage 9 is the first product-visible use of the Stage 8 question-quality foundation. It builds on the approved curated prompt library, prompt quality metadata, and metadata-aware daily question rhythm.

Do not implement AI calls, AI-generated prompts, AI-assisted personalization, Living Portrait, Parent Reflection Coach, parent debrief, summaries, reflection letters, dashboards, scores, streaks, badges, gamification, child labels, developmental claims, clinical language, or parent-facing rubric scores in this stage.

---

User Problem

A new parent can create a child profile, but the app has no memory history yet.

Without context, the first question may be technically valid but emotionally generic. If the first question feels generic, the parent may think the app is only a prompt deck. If it feels gently attuned, the parent may feel the app can help them start a real conversation.

The parent needs a first conversation that feels easy to start, age-aware, and aligned with the kind of conversation they want to have today. The app needs to collect just enough optional context to choose a better first question without making signup or child creation feel like an intake form, assessment, questionnaire, or child profile exercise.

---

Product Intent

First Question Setup should make the first session feel slightly personal, warm, and intentional while preserving low-friction onboarding.

This stage supports the product formula:

Conversation -> Connection -> Understanding -> Memory -> Legacy

The goal is not to understand the whole child yet. It is to choose a better first door into conversation.

First Question Setup should:

* Make the first session feel more intentional.
* Help the parent start with the right tone.
* Preserve low-friction child creation.
* Collect conversation preferences, not child traits.
* Use approved curated prompts only.
* Use existing question-quality metadata to bias selection.
* Remain optional and skippable.
* Avoid assessment, labeling, or clinical language.

Preferred framing:

"Help us choose a first question your child might enjoy."

Avoid:

* "Tell us who your child is."
* "Describe your child's personality."
* "What are your child's challenges?"
* "What does your child struggle with?"
* "What are your parenting goals?"

---

Risk Tier

Use the Standard Path with High-Risk privacy and child-data review.

Stage 9 does not add AI, generated prompts, memory analysis, or third-party calls. It does introduce optional child-scoped setup data that can influence the first product-visible question. That means data minimization, tone, deletion implications, authorization, and child-label avoidance need explicit review.

Release constraints:

* Setup data must be optional.
* Setup data must describe the desired conversation, not the child's identity, traits, behavior, needs, or challenges.
* No setup response should be shown as a label, score, profile, diagnosis, or developmental claim.
* First question selection must use `DailyQuestion.approved_for_selection`.
* The app must fall back quietly when preferences cannot be matched.

---

In Scope

* Define a lightweight optional setup flow after child creation.
* Define the smallest useful setup inputs for choosing a first question.
* Define how setup inputs map to existing `DailyQuestion` metadata.
* Recommend the smallest durable data model option.
* Define selector behavior for preference-biased first question selection.
* Preserve Stage 8D same-day selection stability and rhythm rules.
* Preserve capture flow and prompt snapshot behavior.
* Define copy, tone, guardrails, acceptance criteria, and tests for future implementation.

---

Out Of Scope

* AI-generated first questions.
* AI-assisted interpretation of setup responses.
* AI-assisted daily selection.
* Freeform prompt generation at request time.
* Parsing recent interests into durable child interests.
* Living Portrait.
* Parent Reflection Coach.
* Parent debrief.
* Parent coaching.
* Summaries.
* Reflection letters.
* Dashboards.
* Analytics UI.
* Child labels.
* Personality profiles.
* Diagnosis, developmental claims, or clinical language.
* Gamification, streaks, badges, or scores.
* Notification flows.
* Admin review UI.
* Prompt browsing marketplace.

---

User Flow

Recommended lightweight flow:

1. Parent signs up or signs in.
2. Parent creates a child with name or nickname and birthday.
3. App shows optional First Question Setup.
4. Parent chooses either "Choose a first question" or "Surprise me."
5. If choosing setup, parent answers 2 lightweight setup prompts.
6. App selects one approved curated question from the library.
7. Parent lands on the child home with that selected first question.
8. Capture and save memory flow remains unchanged.

Skippable paths:

* "Surprise me" uses normal Stage 8D selector behavior immediately.
* "Skip for now" returns to the child home without setup.
* Setup must not be a blocking wizard.

Selection timing matters:

* The setup should happen before the child home creates the normal same-day selection.
* If a same-day `DailyQuestionSelection` already exists, setup must not churn or replace it.
* If setup is interrupted, the app should either resume the light setup or fall back to the normal selector without error.

---

Recommended Setup Inputs

Use the smallest useful input set for the first implementation:

1. Preferred first-question style.
2. Preferred first-question depth.

Defer free-text recent interests for the first implementation unless the implementation can use it without AI, fragile keyword parsing, durable child labeling, or awkward copy.

Optional later input:

* A parent-selected topic they would love to hear more about.

Do not ask about personality, struggles, behavior concerns, school performance, emotional challenges, diagnoses, or family conflict.

### Preferred First-Question Style

Question:

"What kind of question might your child enjoy today?"

Options:

* Something playful
* Something imaginative
* Something about their day
* Something about family
* Something thoughtful
* Surprise me

Recommended metadata mapping:

| Parent option | Preferred `question_family` | Preferred `conversation_goal` | Preferred depth |
| --- | --- | --- | --- |
| Something playful | `silly_to_deep` | `laughter` | `light` |
| Something imaginative | `imagination_doorway` | `imagination` | `light` or `medium` |
| Something about their day | `inner_world` or `memory_preserving` | `storytelling` or `memory` | `light` or `medium` |
| Something about family | `relationship_mirror` | `connection` | `medium` |
| Something thoughtful | `inner_world` or `becoming` | `reflection` | `medium` |
| Surprise me | none | none | normal selector rhythm |

Parent-facing labels should remain simple. Do not expose `question_family`, `conversation_goal`, `question_depth`, rubric language, or internal selection reasoning.

### Preferred Depth

Question:

"How deep should the first question feel?"

Options:

* Light and fun
* A little thoughtful
* Something meaningful

Recommended metadata mapping:

| Parent option | Preferred `question_depth` |
| --- | --- |
| Light and fun | `light` |
| A little thoughtful | `medium` |
| Something meaningful | `medium` by default |

"Something meaningful" should map to `medium` in the MVP. Deep prompts should be rare and protected by age and rhythm rules. A future implementation may allow `deep` only when the child is older, the family has enough trust in the ritual, and the prompt is not a heavy relationship mirror by default.

### Recent Interests

Possible later question:

"What has your child been into lately?"

Examples:

drawing, animals, Minecraft, baking, soccer, architecture, music

Recommendation:

Defer free-text interest matching from the first implementation.

Rationale:

* AI interpretation is out of scope.
* Keyword matching would be brittle and could create mismatched or performative prompts.
* Storing this text durably risks turning conversation setup into a child profile.
* The approved prompt library can already feel more intentional through style and depth.

If included later, recent interests should be optional, short, child-scoped, and used only for first-question setup. It should not create durable child labels, interest graphs, profile traits, or AI context without a later privacy review.

### Topic Parent Wants To Hear More About

Possible later question:

"Is there anything you'd love to hear more about?"

Options:

* Their imagination
* Their friendships
* Their daily life
* Their feelings
* Their dreams
* Your relationship
* Not sure yet

Recommended mapping:

| Parent option | Preferred metadata |
| --- | --- |
| Their imagination | `conversation_goal: imagination`, `question_family: imagination_doorway` |
| Their friendships | `category: relationships`, `conversation_goal: storytelling` |
| Their daily life | `category: daily_life`, `conversation_goal: storytelling` |
| Their feelings | `category: feelings`, `question_family: inner_world`, max depth `medium` |
| Their dreams | `category: growth` or `conversation_goal: anticipation` |
| Your relationship | `question_family: relationship_mirror`, max depth `medium` |
| Not sure yet | normal selector rhythm |

For the first implementation, this input is probably more than Stage 9 needs. Prefer style plus depth first.

---

Data Model Recommendation

Stage 9 should use the smallest durable option that survives a refresh or interruption without creating a broad child profile.

Recommended MVP direction:

Add a child-scoped `ChildConversationPreference` record for first-question setup only.

Suggested fields:

* `child_profile_id`
* `first_question_style`
* `first_question_depth`
* `first_question_topic`, optional and likely deferred
* `recent_interests_text`, optional and likely deferred
* `completed_at`
* timestamps

Recommended first-slice fields:

* `child_profile_id`
* `first_question_style`
* `first_question_depth`
* `completed_at`

Why this over `ChildProfile` fields:

* It creates a clearer boundary between conversation preference and child identity.
* It avoids making setup answers feel like durable child traits.
* It can be made optional, resettable, editable, or disposable later.
* It keeps `ChildProfile` focused on basic identity data needed for ownership and age-aware selection.

Tradeoff:

* A new model adds more surface area than fields on `ChildProfile`.
* The boundary is worth it because the product must avoid profile creep.

Alternative A: Store on `ChildProfile`

Pros:

* Simple.
* Easy to query.
* Child-scoped.

Cons:

* Blurs conversation preference with child identity.
* Makes setup feel more like a durable profile.
* Increases the chance later features accidentally treat setup choices as child traits.

Alternative B: No persistence beyond first selection

Pros:

* Minimal data collection.
* Avoids profile creep.

Cons:

* Less resilient if the flow is interrupted.
* Harder to reason about routing, refresh, and future editability.
* Harder to test setup completion and skip states cleanly.

Do not create a broad child trait, personality, interest, challenge, needs, or assessment model.

Deletion and privacy note:

If a child profile is deleted, setup preferences should be deleted with it. Setup preference values should not be logged as sensitive detail, exported as labels, or shown as parent-facing analysis.

---

Selection Behavior

First Question Setup should bias selection from the existing curated library. It should not create questions.

Eligible source:

* `DailyQuestion.approved_for_selection`
* Age-fit prompts when possible.
* Existing metadata fields: `question_family`, `question_depth`, `conversation_goal`, and category only where useful.
* Existing Stage 8D rhythm and fallback rules.
* All-age fallback when needed.

Recommended behavior:

* If a same-day `DailyQuestionSelection` already exists, return it unchanged.
* If setup is skipped, use the normal Stage 8D selector.
* If setup style maps to a `question_family` or `conversation_goal`, prefer matching prompts.
* If setup depth maps to `question_depth`, prefer that depth.
* If the child is young, avoid `deep` prompts by default.
* For "Something meaningful," prefer `medium`; do not jump straight to `deep`.
* Prefer age-eligible matches before all-age matches.
* Respect recent-repeat, family, goal, deep, and relationship mirror cooldown rules when alternatives exist.
* If no approved prompt matches setup preferences, relax setup preferences and fall back to normal rhythm-aware selection.
* Persist the selected question through `DailyQuestionSelection` as usual.
* Preserve `presented_prompt` and prompt snapshot behavior.

Possible implementation shape after approval:

* Extend `DailyQuestionSelector` with optional first-question preference input rather than creating a separate engine.
* Add a narrow preference-biased candidate chain before the current curated fallback chain.
* Keep existing follow-up behavior out of the first-question path for a new child with no memories.
* Add a source value only if needed for auditability, such as `first_question_setup`; otherwise keep the selected question as curated and rely on the setup preference record for context.

Open implementation question:

Should `DailyQuestionSelection.source_type` add `first_question_setup`?

Recommended answer:

Probably yes if the team wants clear auditability and testability around why the first question was selected. It should remain internal and not be displayed as a parent-facing label. If avoiding model churn is more important, keeping `curated` is acceptable because the selected prompt still comes from the curated library.

Failure behavior:

The parent should never see an error because setup preferences could not be matched. The app should choose the safest approved fallback and continue the ritual.

---

UX Copy And Tone

The setup should feel warm, light, optional, and parent-led.

Possible heading:

"Let's choose a first question for Gianna."

Possible supporting copy:

"A few quick choices can help us start with something that feels natural. You can always choose another question."

Possible primary action:

"Choose a first question"

Possible secondary actions:

* "Surprise me"
* "Skip for now"

Setup question copy:

* "What kind of question might your child enjoy today?"
* "How deep should the first question feel?"

Avoid:

* "Personalize based on your child's profile"
* "Analyze your child"
* "Tell us your child's personality"
* "What does your child struggle with?"
* "What are your parenting goals?"
* "Complete assessment"
* "Build profile"
* "Optimize questions"

UI principles:

* Keep the flow to one short screen or two very small steps.
* Make "Surprise me" visible and low-friction.
* Keep options touch-friendly and mobile-aware.
* Do not expose internal metadata, matching explanations, quality scores, or rubric terms.
* Do not require the parent to understand prompt taxonomy.

---

Guardrails

Stage 9 must avoid:

* Personality traits.
* Behavior concerns.
* Diagnoses.
* Emotional struggles.
* School performance.
* Discipline issues.
* Family conflict.
* Clinical wording.
* Parent guilt.
* Required onboarding surveys.
* AI-generated questions.
* AI-assisted interpretation.
* Long forms.
* Forced vulnerability.
* Making setup feel like assessment.
* Making the app sound like it knows the child.

The setup should ask what kind of conversation might work today, not who the child is.

---

Interaction With Existing Ritual

Stage 9 must preserve the core ritual:

child home -> selected question -> capture -> save memory -> archive

Existing behavior to preserve:

* One stable same-day question per child.
* Selected question carries into capture.
* Capture can still choose another question.
* Saved memories preserve `prompt_snapshot`.
* Retired prompts still render for existing selections and memories.
* Skipping setup uses normal Stage 8D selector behavior.

First setup should not become a new destination or dashboard. Its only job is to help choose the first question and then get out of the way.

---

Tests For Future Implementation

Expected model tests:

* `ChildConversationPreference` belongs to `ChildProfile`.
* Preference values are constrained to approved setup options.
* Preference record is optional for a child.
* Deleting a child deletes the setup preference.
* No child labels, traits, scores, or profile fields are created.

Expected request/system tests:

* A new child can skip setup and receive the normal selected question.
* A new child can choose "Surprise me" and receive the normal selected question.
* A new child can complete setup and land on child home with a selected first question.
* Setup is not shown as a blocking requirement.
* Existing same-day selection remains stable if setup is revisited.
* Selected setup question carries into capture.
* Saved memory stores `prompt_snapshot`.
* Another user's child setup is not accessible.

Expected selector/service tests:

* Setup preferences select only an approved prompt.
* Setup preferences prefer age-fit prompts.
* Setup preferences prefer requested `question_depth` when available.
* Setup preferences prefer requested `question_family` or `conversation_goal` when available.
* Setup gracefully falls back when no matching approved prompt exists.
* Deep prompts are not selected for very young children by default.
* "Something meaningful" maps to `medium` by default.
* Existing same-day selection remains stable.
* Skipping setup preserves existing Stage 8D behavior.
* No AI/provider class is invoked.

Expected prompt library checks:

* Existing seed library still passes `DailyQuestions::QuestionQualityEvaluator`.
* No setup option requires prompts outside the approved curated library.
* No parent-facing setup copy contains clinical, assessment, labeling, scoring, or profile language.

---

Acceptance Criteria

Brief acceptance:

* Stage 9 brief exists under `docs/features/active/`.
* No code is implemented.
* First Question Setup is optional and skippable.
* Setup collects conversation preferences, not child assessment data.
* Recommended setup inputs are small and mapped to existing prompt metadata.
* Recommended data model avoids broad child profile creep.
* Selection uses approved curated prompts only.
* Fallback behavior is defined.
* Interaction with same-day selection, capture, and prompt snapshots is defined.
* No AI, summaries, Living Portrait, coaching, debrief, dashboards, labels, scores, streaks, badges, or gamification are introduced.

Future implementation acceptance:

* Parent can create a child and optionally complete setup.
* App selects a first question using setup preferences when possible.
* Skipping setup preserves existing behavior.
* Selected question remains stable.
* Capture flow remains unchanged.
* Tests cover preference matching, fallback, privacy boundaries, and capture continuity.

---

Recommended Implementation Slice After Approval

Smallest useful slice:

1. Add optional First Question Setup after child creation.
2. Store a minimal `ChildConversationPreference` with style, depth, and completion timestamp.
3. Bias first question selection from `DailyQuestion.approved_for_selection` using existing metadata.
4. Fall back to the Stage 8D selector when setup is skipped, incomplete, or unmatched.
5. Preserve existing `DailyQuestionSelection`, `presented_prompt`, capture, and memory snapshot behavior.
6. Keep setup copy warm, optional, and mobile-first.

Do not include free-text recent interests in the first slice. Add it later only after a separate review confirms it can be used without AI interpretation, fragile keyword matching, profile creep, or child labels.

Challenge note:

The tempting larger version would collect interests, personality, parent hopes, child challenges, and relationship context, then use AI to personalize an opening question. That would make the first moment feel heavier and risk turning a relationship ritual into an intake product. Stage 9 should instead prove that two gentle preferences plus a strong curated library can make the first question feel better.

---

Open Questions

* Should setup be a single screen or two short screens?
* Should `DailyQuestionSelection.source_type` add `first_question_setup` for internal auditability?
* Should completed first-question preferences be editable later, or are they only for first setup?
* Should setup be offered only immediately after child creation, or also when an existing child has no memories and no selection yet?
* Should "Something about family" avoid relationship mirror prompts for children under a specific age unless a medium all-age prompt exists?
* Should the setup record be deleted after the first question is selected, or retained as minimal child-scoped conversation preference for future editability?

Recommended answers for MVP:

* Use one short screen if possible.
* Add `first_question_setup` source type if it keeps implementation and tests clearer.
* Do not build editing in the first slice.
* Offer setup immediately after child creation only.
* Keep family prompts medium and age-aware; avoid deep relationship mirror prompts for younger children.
* Retain the minimal preference record for refresh resilience and future editability, but do not treat it as a child profile.

---

Implementation Notes

Stage 9 implemented the smallest approved non-AI First Question Setup slice:

* Added `FirstQuestionPreference` as a narrow child-scoped model.
* Stored only `child_profile_id`, `first_question_style`, `first_question_depth`, `completed_at`, and timestamps.
* Added `ChildProfile has_one :first_question_preference, dependent: :destroy`.
* Added `first_question_setup` as an internal `DailyQuestionSelection.source_type`.
* Redirected newly created child profiles to a one-screen optional First Question Setup.
* Added setup options for style and depth only.
* Kept "Skip for now" and "Surprise me" as low-friction paths to normal Stage 8D selector behavior.
* Extended `DailyQuestionSelector` with an optional `first_question_preference:` argument.
* Preserved existing selector behavior for all callers that do not pass a first question preference.
* Preserved same-day selection stability by returning existing selections before setup logic runs.
* Selected only from `DailyQuestion.approved_for_selection`.
* Mapped "meaningful" depth to `medium`, not `deep`.
* Used style/depth preferences as soft filters and fell back quietly to normal rhythm-aware selection when no match exists.
* Preserved `presented_prompt`, capture continuity, and saved memory `prompt_snapshot` behavior.
* Did not add AI calls, generated prompts, interest parsing, child labels, assessment language, dashboards, scores, streaks, badges, summaries, Living Portrait, Parent Reflection Coach, parent debrief, or editing flows.

Verification:

* Focused model, service, request, child profile, and memory response specs passed.
* Prompt library seed and deterministic question-quality evaluator specs passed.
* RuboCop passed for touched Ruby files.
