# Test plan

## Objective

Check whether the Toolshop web shop meets its user stories and is safe to release, and report every defect with enough detail to reproduce it.

## Application under test

[Toolshop](https://github.com/testsmith-io/practice-software-testing) by Testsmith, version "Sprint 5 with bugs", commit `296d0fb`. It is an Angular shop with a Laravel REST API and a MariaDB database, published for testing practice. This version contains deliberate defects.

## Scope

| In scope | Out of scope |
|---|---|
| Registration, login, account lock | Admin pages |
| Catalogue, search, filters, sorting | Chat widget |
| Cart, checkout, invoices | Load and performance testing |
| Contact form and file upload | Languages other than English |
| Profile and favourites | Browsers other than Chromium |
| REST API and database checks | Real payments and e-mail delivery |

## Test basis

Six user stories and one improvement issue from the project (US3370, US6120, US3411, US3424, US6100, US3206, ISSUE-1200). Areas without a story use derived requirements (DR-01 to DR-15), which are my reading of the page labels and messages. Both are listed in [traceability.md](traceability.md).

## Approach

| Technique | Used for |
|---|---|
| Equivalence partitioning | E-mail formats, names, file types |
| Boundary value analysis | Password length, message length, file size, quantity |
| State transition | Failed sign ins and account lock |
| Requirement validation | Acceptance criteria of the user stories |
| Negative testing | Empty forms, wrong credentials, missing rights |
| Exploratory testing | One session, see [exploratory-session.md](exploratory-session.md) |
| API testing | Postman collection with positive and negative requests |
| SQL testing | Read-only checks on stored data |

## Environment

| Item | Value |
|---|---|
| Shop | Local build, `http://localhost:4200` |
| API | Local, `http://localhost:8091`, production mode, e-mail written to the log |
| Database | MariaDB 10.11, reset to the project seed data before the run |
| Browser | Chromium, 1280 x 900, and 375 x 812 for the phone check |

One limit: the icon font could not load in this environment, so missing icons were not reported.

## Entry and exit criteria

- **Entry:** shop, API and database run, and the seed data is loaded.
- **Exit:** all planned cases are executed or marked blocked, and every failed case is linked to a bug report.
- **Release:** no open Critical or High bug.

## Severity

| Level | Meaning |
|---|---|
| Critical | Data exposure or loss, or a customer is locked out |
| High | A main function fails or a security control is missing |
| Medium | A function works partly or shows wrong data |
| Low | Text, layout or minor usability problem |

## Regression set

After a fix, repeat the failed case and all High priority cases of the same area. Before a release, repeat all High priority cases.

## Risks

| Risk | Response |
|---|---|
| Derived requirements may differ from what the owner wants | They are marked as derived in the traceability table |
| The public demo is shared and its data changes | Results come from a local copy with fixed seed data |
