# Phase 3 — Written Answers

## SOLID Self-Check

- [x] **S — Single Responsibility**: Each class has one reason to change. ConsoleHandler only prints. FileHandler only writes to disk. The router only dispatches. The menu loop lives entirely in main.rb and nothing else.

- [x] **O — Open/Closed**: SlackHandler and HtmlDashboardHandler were both added by creating a new file and adding one line in main.rb. The router, the base Handler, and every other handler were not touched.

- [x] **L — Liskov Substitution**: Any handler in the registered list can be replaced with another Handler subclass and the router continues to work without modification. They are fully interchangeable from the router's point of view.

- [x] **I — Interface Segregation**: The Handler base class defines exactly one method: `handle(event)`. No handler is forced to implement anything it does not use.

- [x] **D — Dependency Inversion**: Open `event_router.rb`. The words `ConsoleHandler`, `FileHandler`, `HtmlDashboardHandler`, or `SlackHandler` do not appear anywhere in that file. The router holds an array of objects and calls `handle` on each one — it depends only on the abstraction.

---

## Bonus — The Architect's Test

The prompt: your product manager just asked for Slack notifications on every logged event.

**1. What would you name the new class and where would it live?**

`SlackHandler`, placed at `handlers/slack_handler.rb`. The name matches the convention every other handler follows, and the location keeps all outputs in the same directory.

**2. What is the one method it must implement?**

`handle(event)` — the same contract defined in the base `Handler` class. If it is missing, a `NotImplementedError` is raised at runtime the first time a Slack event fires.

**3. List every existing file you would open to plug it in.**

Only one: `main.rb`. Add `require_relative 'handlers/slack_handler'` at the top and `router.register(SlackHandler.new)` in the wiring section.

**4. If that list includes the router or the shared interface — stop. Name the violated principle and fix the design before touching any code.**

It does not include the router or the shared interface. The list is exactly one file. This is the Open/Closed Principle working correctly: the system is open for extension (new handler) and closed for modification (nothing existing changes).

**Verification after implementing:**

The written answers were correct. `event_router.rb` and `handler.rb` were not opened. The router dispatched to SlackHandler the same way it dispatches to every other handler, with no awareness of what it was calling.
