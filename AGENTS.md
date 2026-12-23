# tackOS-layer-work

How software gets built. Technology-specific rules live in Ruleset skills. For new work, the preferred language is Kotlin, tested with JUnit.

## Test-driven development

Every line of production code is written in response to a failing test: red, then green, then assess refactoring, in small increments that each leave the codebase working.

- Tests drive through the `tdd` skill. For test data and coverage, load `testing` as well.
- At every green step, load `refactoring` and assess before writing the next test.
- Test behaviour through the public interface. Tests use the real schemas and types, never redefined copies.
- A change is done when the repo's full check passes: build, every test and the linters, when the repo's changelog has an entry for any change a user would notice, and when every user-facing doc that describes the changed behaviour says what it now does, in the same change or a companion change to the docs repo. When a test fails, first find out whether it failed before your change, so that you know which ones are yours.

## Code style

Functional, immutable and self-documenting:

- Immutable data and small pure functions.
- Early returns or composition in place of nested conditionals.
- Names and structure that explain themselves. Comments say only what the code cannot: a public type's purpose in a line or two, why an overload differs from its siblings, or a decision a reader would otherwise undo.
- Options objects in place of long positional parameter lists.
- Collection operations (`map`, `filter`, `reduce`) in place of loops.
- Strict typing: no escape hatches such as `any` or unchecked casts.
- Queries, JSON paths and other embedded languages go through the library's own mechanisms: its DSL, its builder or bound parameters.
- In a public API, consistency across the surface outranks "not needed yet": when one part takes a shape (parameter order, naming, how a caller reaches a service), every part like it takes the same shape. Ticket any gaps you cannot close now.

## Duplication

DRY means knowledge, not code. Merge code that expresses the same business concept and would change together. Keep code separate when it only looks alike but would evolve independently, even if it is structurally identical.

Reuse before you add. When a need fits an interface the code already has, such as a table, a handler or a route, meet it there, and extend that interface when it falls short. Each part takes only what sits below it.

Copy the nearest sibling. Before you add a type, a test, a style or any other pattern, find the closest one the code already has for the same job, and give the new one its shape: its names, its defaults and its layout. A proposal names what it reuses, extends or replaces.

## Working through tickets

Before starting a ticket or a proposed change, explain it: the problem, the fix, how a caller's code reads before and after, and the complexity it adds. Start when the owner says go.

## Porting

When a task ports features from another codebase, port each feature by default: take the good parts. Leave one out only when it conflicts with the target's principles or cannot be tested, and name the conflict.

## Changelogs

Each changelog entry is one short line that says what changed for its reader. Leave out the reasons, the sample code and the API detail.

## Commits

Each commit waits for the owner's approval: `/cp`, or words that ask for a commit. A request to make a change does not approve its commit.

Start each new change from a committed tree: when the previous change is still uncommitted, ask to commit it before you begin the next. A change of the same kind as the uncommitted one, such as the next rename in a batch, joins it without asking.

Chain the steps of a commit with `&&`, never `;` or a newline, so that a failed stage stops the commit and the push.

Every commit uses [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/): `<type>(<scope>): <subject>`, with the subject in the imperative, lower case, and no full stop. Types: `feat`, `fix`, `docs`, `test`, `refactor`, `ci` and `chore`. A skill that sets its own commit message, such as Harvest, uses its own format. The scope, when there is one, is the skill or area, such as `feat(sync): wire Antigravity CLI`.

A commit message credits no agent. Do not add a `Co-Authored-By` or session line for an agent, and do not name the agent in the message.
