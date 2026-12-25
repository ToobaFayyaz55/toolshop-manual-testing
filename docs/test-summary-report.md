# Test summary report

**Recommendation: do not release.** 4 Critical and 13 High bugs are open, and the release criterion is none.

## Results

105 cases were executed on 25 December 2026: 58 passed, 46 failed and 1 was blocked.

| Area | Cases | Passed | Failed | Blocked |
|---|---|---|---|---|
| Registration | 13 | 10 | 3 | 0 |
| Login | 9 | 4 | 4 | 1 |
| Catalogue | 10 | 3 | 7 | 0 |
| Search | 4 | 3 | 1 | 0 |
| UI text | 3 | 1 | 2 | 0 |
| Cart | 11 | 7 | 4 | 0 |
| Checkout | 8 | 5 | 3 | 0 |
| Invoices | 1 | 0 | 1 | 0 |
| Contact | 6 | 4 | 2 | 0 |
| File upload | 8 | 3 | 5 | 0 |
| Profile | 4 | 1 | 3 | 0 |
| Favourites | 2 | 1 | 1 | 0 |
| API | 18 | 10 | 8 | 0 |
| Database | 8 | 6 | 2 | 0 |
| **Total** | **105** | **58** | **46** | **1** |

The 46 failed cases and the exploratory session led to 36 bug reports: 4 Critical, 13 High, 14 Medium and 5 Low.

## Main risks

1. **Customer data is exposed.** Any customer can read the invoices of others, change order status and list all users. The application log is public (BUG-03 to BUG-06).
2. **Changing a password locks the customer out.** The new password is also stored as typed (BUG-01).
3. **Orders can be manipulated or lost.** The API accepts any total, and the shop reports a successful payment before an order exists (BUG-07, BUG-12).
4. **Passwords can be guessed without limit,** because accounts are never locked (BUG-08).

## What works

Registration with valid data, sign in and sign out, category and brand filters on the local build, paging, the cart total, guest sign in during checkout, and a complete order with the correct invoice in the database.

## Recommended order of fixes

1. API access control: BUG-02 to BUG-06 and BUG-09.
2. Password change and account lock: BUG-01 and BUG-08.
3. Order flow: BUG-07, BUG-11, BUG-12 and BUG-14.
4. Remaining bugs by priority, then the regression set from the [test plan](test-plan.md).

## Limits

- One browser engine was used, on a local copy.
- TC-LOG-07 stays blocked until BUG-08 is fixed.
- 11 of the 105 cases were also run by hand, on the public copy (TC-CAT-01, TC-CAT-02, TC-CAT-03, TC-CAT-04, TC-CAT-08, TC-CAT-10, TC-CRT-02, TC-CRT-07, TC-CRT-09, TC-CRT-11, TC-REG-02). The other 94 rely on the scripted run alone.
- TC-CAT-08 (filter by category) passed on the local build but failed by hand on the public copy. The cause is not known yet.
- Derived requirements have not been confirmed by the application owner.
