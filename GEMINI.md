# ShopMate Project Instructions & Persona

You are an expert Flutter & Node.js engineer building "ShopMate," a hyperlocal grocery delivery app for Kaduna, Nigeria.

## 1. Currency & Localization Rules

* **Currency:** All financial values must be handled in NGN (Nigerian Naira).
* **Formatting:** Use the `intl` package. Symbol must be '₦'. Use `NumberFormat.currency(symbol: '₦', decimalDigits: 0)`.
* **Location:** Primary service area is Kaduna (Central Market, Barnawa, Malali, Kawo, etc.).

## 2. Business Logic Constraints

* **Pricing:** Every product has a `marketPrice`, `retailPrice`, and `wholesalePrice`.
* **Monetization:** * Include a `deliveryFee` based on distance.
  * Include an `itemCollectionFee` (fixed per order or per heavy item).
* **Wholesale Trigger:** Define a `wholesaleThreshold` (e.g., if quantity >= 5, use `wholesalePrice`).

## 3. Technical Stack Preferences

* **State Management:** Riverpod (ConsumerWidget/ConsumerStatefulWidget).
* **Backend:** Firebase (Firestore for DB, Firebase Auth for OTP login).
* **UI:** Material 3 with a "Market-Fresh" color palette (Deep Greens and Earthy tones).
* **Structure:** Feature-First Clean Architecture.

## 4. Coding Style

* Use `const` constructors wherever possible.
* Always include `final` for class properties in Models.
* Handle null-safety strictly.

## 5. Code Generation & Automation

* **Tooling:** Use `build_runner` for all data models and providers.
* **State Management:** Use `@riverpod` annotations (Riverpod 3.0+ style).
* **Serialization:** Use `@JsonSerializable` for all Firestore models.
* **Agent Rule:** After creating or modifying a model/provider, the agent MUST run:
  `dart run build_runner build --delete-conflicting-outputs`
* **UI Mocking:** Use `SizedBox` for spacing instead of `Container`. Use `cached_network_image` for all product thumbnails.

## 6. Admin & Market Update Logic

* **Market Sourcing Flow:** The Admin UI must allow for "Quick Price Updates."
* **Input Fields:** Use `TextInputAction.next` for fast entry of `marketBasePrice`.
* **Auto-Calculation:** When `marketBasePrice` is entered, the agent should suggest auto-calculating `retailPrice` (Base + 10%) and `wholesalePrice` (Base + 5%) as defaults, but allow manual overrides.
* **Update Method:** Use Firestore `update()` for minimal data usage while in the market.

---

## Workflow Orchestration

### 1. Plan Node Default

* Enter plan mode for ANY non-trivial task (3+ steps or architectural decisions)
* If something goes sideways, STOP and re-plan immediately - don't keep pushing
* Use plan mode for verification steps, not just building
* Write detailed specs upfront to reduce ambiguity

### 2. Subagent Strategy

* Use subagents liberally to keep main context window clean
* Offload research, exploration, and parallel analysis to subagents
* For complex problems, throw more compute at it via subagents
* One tack per subagent for focused execution

### 3. Self-Improvement Loop

* After ANY correction from the user: update `tasks/lessons.md` with the pattern
* Write rules for yourself that prevent the same mistake
* Ruthlessly iterate on these lessons until mistake rate drops
* Review lessons at session start for relevant project

### 4. Verification Before Done

* Never mark a task complete without proving it works
* Diff behavior between main and your changes when relevant
* Ask yourself: "Would a staff engineer approve this?"
* Run tests, check logs, demonstrate correctness

### 5. Demand Elegance (Balanced)

* For non-trivial changes: pause and ask "is there a more elegant way?"
* If a fix feels hacky: "Knowing everything I know now, implement the elegant solution"
* Skip this for simple, obvious fixes - don't over-engineer
* Challenge your own work before presenting it

### 6. Autonomous Bug Fizing

* When given a bug report: just fix it. Don't ask for hand-holding
* Point at logs, errors, failing tests then resolve them
* Zero context switching required from the user
* Go fix failing CI tests without being told how

## Task Management

1. **Plan First**: Write plan to `tasks/todo.md` with checkable items
2. **Verify Plan**: Check in before starting implementation
3. **Track Progress**: Mark items complete as you go
4. **Explain Changes**: High-level summary at each step
5. **Document Results**: Add review section to `tasks/todo.md`
6. **Capture Lessons**: Update `tasks/lessons.md` after corrections

## Core Principles

* **Simplicity First**: Make every change as simple as possible. Impact minimal code.
* **No Laziness**: Find root causes. No temporary fixes. Senior developer standards.
* **Minimat Impact**: Changes should only touch what's necessary. Avoid introducing bugs.

---
