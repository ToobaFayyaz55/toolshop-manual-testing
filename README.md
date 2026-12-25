# Toolshop manual testing project

A complete manual testing cycle for an online tool shop: plan, scenarios, 105 test cases, results, 36 bug reports and a release recommendation.

| Cases | Passed | Failed | Blocked | Bugs |
|---|---|---|---|---|
| 105 | 58 | 46 | 1 | 36 |

**Result:** do not release. See the [test summary report](docs/test-summary-report.md).

![The shop reports a successful payment, but no order exists yet](evidence/TC-CHK-07.jpg)

## What is inside

| File | Content |
|---|---|
| [Test plan](docs/test-plan.md) | Scope, approach, environment, exit criteria |
| [Test scenarios](docs/test-scenarios.md) | What is tested in each area |
| [Test cases](docs/test-cases.md) | Steps, data and expected results |
| [Execution results](docs/execution-results.md) | What happened in each case |
| [Bug reports](docs/bug-reports.md) | Steps, expected and actual results, screenshots |
| [Traceability](docs/traceability.md) | Requirements linked to cases and bugs |
| [Exploratory session](docs/exploratory-session.md) | Charter and observations |
| [Summary report](docs/test-summary-report.md) | Results, risks and recommendation |
| [Workbook](toolshop-test-workbook.xlsx) | Cases, results and bugs in Excel |
| [Postman collection](api/toolshop.postman_collection.json) | 18 API cases |
| [SQL checks](sql/data-checks.sql) | 8 read-only data checks |

## The application

[Toolshop](https://github.com/testsmith-io/practice-software-testing) is a practice shop by Testsmith. I did not build it. The version tested here contains deliberate defects, and Testsmith publishes its own list of them. The cases here were written from the user stories and the running application, not from that list.

## How it was tested

The test documents and the first run on 25 December 2026 were prepared with AI assistance (Claude), which drove the browser with a script on a local copy. The "Manual check" columns in the workbook are for my own hands-on run.

| Run | Cases | Where |
|---|---|---|
| Script | All 105 | Local copy |
| By hand | 11: TC-CAT-01, TC-CAT-02, TC-CAT-03, TC-CAT-04, TC-CAT-08, TC-CAT-10, TC-CRT-02, TC-CRT-07, TC-CRT-09, TC-CRT-11, TC-REG-02 | Public copy, 25 December 2026 |

The hand results are listed under [Manual check](docs/execution-results.md#manual-check). An empty "Manual check" cell in the workbook means the case has only been run by script. The hand run also found a bug that the script had missed (BUG-32).

## Repeat the tests

**In the browser:** follow the [test cases](docs/test-cases.md) on the [public copy](https://with-bugs.practicesoftwaretesting.com). It is shared, so its data can differ from the local run.

**Locally:** follow the Docker steps in the [Toolshop README](https://github.com/testsmith-io/practice-software-testing#readme) with `SPRINT=sprint5-with-bugs`.

**API:** import the collection into Postman and run it, or use Newman:

```
npx newman run api/toolshop.postman_collection.json
```

The collection expects the local API at `http://localhost:8091`. Change `baseUrl` to use another copy. API-09, API-11, API-12, API-15 and API-18 can write data, so use a copy you may change. Eight checks fail on purpose: each one is a reported bug.

**SQL:** run [data-checks.sql](sql/data-checks.sql) on the local database.
