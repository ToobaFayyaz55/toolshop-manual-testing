# Exploratory session

**Charter:** walk through the shop as a new customer, from registration to a paid order, and note anything the planned cases do not cover.

**Date:** 25 December 2026

| Observation | Follow-up |
|---|---|
| On the registration page the country list is labelled State, and the state field is labelled Country | BUG-30 |
| Registering a known e-mail shows a password hint | Expected result of TC-REG-06 made stricter, BUG-10 |
| "Payment was successful" appears before any order exists | TC-CHK-07 added, BUG-12 |
| An order sent to the API can carry any total | API-18 and SQL-01 added, BUG-07 |
| Rentals are not in the main catalogue | They have their own page, so TC-CAT-07 counts only the 26 other products |
| A quantity of 0 or -1 becomes 1 when added to the cart | Accepted, but no message explains the correction |
