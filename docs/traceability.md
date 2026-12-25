# Requirements and traceability

Stories come from the Toolshop project. Derived requirements are my own reading of the application and are not confirmed by its owner.

| Requirement | Meaning | Source | Cases | Failed | Bugs |
|---|---|---|---|---|---|
| US3370 | Lock the user after three consecutive failed sign ins | User story | TC-LOG-01, TC-LOG-02, TC-LOG-03, TC-LOG-04, TC-LOG-05, TC-LOG-06, TC-LOG-07, API-01, API-02 | 4 | BUG-08, BUG-26, BUG-33 |
| US6120 | A disabled account cannot sign in | User story | TC-LOG-08 | 0 |  |
| US3411 | Sign in during checkout | User story | TC-CHK-01, TC-CHK-02 | 0 |  |
| US3424 | Contact form | User story | TC-CON-01, TC-CON-02, TC-CON-03, TC-CON-04, TC-CON-05, TC-CON-06, API-11, API-12 | 3 | BUG-20, BUG-31 |
| US6100 | Attachments: txt, pdf or jpg, above 0 KB and up to 500 KB | User story | TC-UPL-01, TC-UPL-02, TC-UPL-03, TC-UPL-04, TC-UPL-05, TC-UPL-06, TC-UPL-07, TC-UPL-08 | 5 | BUG-17, BUG-19, BUG-34 |
| US3206 | Passwords are stored hashed | User story | SQL-04 | 1 | BUG-01 |
| ISSUE-1200 | Search shows matching products and their number | Improvement issue | TC-SRC-01, TC-SRC-02, TC-SRC-03, TC-SRC-04, API-08 | 1 | BUG-21 |
| DR-01 | Registration checks every mandatory field, e-mail, date of birth (18+) and name | Derived | TC-REG-01, TC-REG-02, TC-REG-03, TC-REG-04, TC-REG-05, TC-REG-06, TC-REG-11, TC-REG-12, TC-REG-13, API-10, SQL-08 | 2 | BUG-10, BUG-25 |
| DR-02 | Password length is 10 to 40 characters | Derived from the form message | TC-REG-07, TC-REG-08, TC-REG-09, TC-REG-10 | 1 | BUG-24 |
| DR-03 | Account pages need a signed-in user | Derived | TC-LOG-09 | 0 |  |
| DR-04 | Sorting matches the chosen label | Derived | TC-CAT-01, TC-CAT-02, TC-CAT-03, TC-CAT-04, TC-CAT-05 | 5 | BUG-15, BUG-18 |
| DR-05 | Filters limit the list to matching products | Derived | TC-CAT-06, TC-CAT-08, TC-CAT-09, TC-CAT-10 | 2 | BUG-16, BUG-18 |
| DR-06 | Every product can be found and read | Derived | TC-CAT-07, API-05, API-06, API-07, SQL-06 | 0 |  |
| DR-07 | Pages have correct text, working images and fit a phone | Derived | TC-UI-01, TC-UI-02, TC-UI-03 | 2 | BUG-35, BUG-36 |
| DR-08 | Quantity is at least 1 and at most the stock | Derived | TC-CRT-01, TC-CRT-02, TC-CRT-03, TC-CRT-04, TC-CRT-05, TC-CRT-06, TC-CRT-10, TC-CRT-11, SQL-05 | 2 | BUG-23, BUG-32 |
| DR-09 | Totals are always calculated correctly | Derived | TC-CRT-07, TC-CRT-08, TC-CRT-09, API-18, SQL-01, SQL-02 | 4 | BUG-07, BUG-11, BUG-22 |
| DR-10 | Checkout needs a full address and a real payment method | Derived | TC-CHK-03, TC-CHK-04, TC-CHK-05, TC-CHK-06, TC-CHK-07, TC-CHK-08 | 3 | BUG-12, BUG-28, BUG-29 |
| DR-11 | Invoices match the order | Derived | TC-INV-01, SQL-03 | 1 | BUG-14 |
| DR-12 | Profile shows and saves customer data | Derived | TC-PRO-01, TC-PRO-02 | 2 | BUG-13, BUG-27 |
| DR-13 | Password change is safe, and password data is never exposed | Derived | TC-PRO-03, TC-PRO-04, API-04 | 2 | BUG-01, BUG-09 |
| DR-14 | Favourites can be added and removed, with feedback | Derived | TC-FAV-01, TC-FAV-02, SQL-07 | 1 | BUG-32 |
| DR-15 | Only authorised users reach protected API data | Derived | API-03, API-09, API-13, API-14, API-15, API-16, API-17 | 5 | BUG-02, BUG-03, BUG-04, BUG-05, BUG-06 |
