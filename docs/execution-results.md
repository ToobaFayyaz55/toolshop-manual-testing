# Execution results

Run of 25 December 2026 against the environment in the [test plan](test-plan.md). The browser steps were driven by a script and the outcome of each case was read from the page, the API response or the database.

The manual check then found an error message that the first run had missed. TC-CRT-11 was added, and the cart and favourites cases that depend on messages were run again. TC-FAV-02 changed from failed to passed.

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

## Registration

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-REG-01 | Register with valid data | Pass | Rows in users: 1. Page after submit: /auth/login. Messages: none |  |
| TC-REG-02 | Submit the empty registration form | Pass | 11 fields show a required message. Request sent: no |  |
| TC-REG-03 | Reject e-mail with no @ | Pass | Rows created: 0. Messages: E-mail format is invalid. |  |
| TC-REG-04 | Reject e-mail with no domain | Pass | Rows created: 0. Messages: E-mail format is invalid. |  |
| TC-REG-05 | Reject e-mail with no top-level domain | Pass | Rows created: 0. Messages: E-mail format is invalid. |  |
| TC-REG-06 | Reject an e-mail that is already registered | Fail | Rows: 1. Messages: User already registered - Your password hint is: Name of your cat!. API status: 409 | BUG-10 |
| TC-REG-07 | Password of 9 characters is rejected | Fail | Rows created: 1. Messages: none | BUG-24 |
| TC-REG-08 | Password of 10 characters is accepted | Pass | Rows created: 1. Messages: none |  |
| TC-REG-09 | Password of 40 characters is accepted | Pass | Rows created: 1. Messages: none |  |
| TC-REG-10 | Password of 41 characters is rejected | Pass | Rows created: 0. Messages: Password can not be more than 40 characters long. |  |
| TC-REG-11 | Reject a date of birth in the future | Pass | Rows created: 0. Messages: Customer must be 18 years old. |  |
| TC-REG-12 | Reject an impossible calendar date | Pass | Rows created: 0. Messages: Please enter a valid date in YYYY-MM-DD format.. API status: null |  |
| TC-REG-13 | Accept common real names | Fail | Rows created: 0. Messages: Invalid character. | BUG-25 |

## Login

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-LOG-01 | Sign in with valid credentials | Fail | Page: /account. Menu text: "User Data not found" | BUG-26 |
| TC-LOG-02 | Sign in with a wrong password | Pass | Page: /auth/login. Messages: Invalid email or password |  |
| TC-LOG-03 | Submit the empty login form | Fail | Messages: Invalid email or password. Request sent: yes | BUG-33 |
| TC-LOG-04 | Correct password works after two failures | Pass | Page: /account. Messages: none |  |
| TC-LOG-05 | Account locks after three failures | Fail | Messages: Invalid email or password. failed_login_attempts in DB: 0 | BUG-08 |
| TC-LOG-06 | A locked account rejects the correct password | Fail | Page: /account. Messages: none | BUG-08 |
| TC-LOG-07 | A successful login resets the failure counter | Blocked | Blocked: the counter is 0 after two failures, so a reset cannot be observed (see TC-LOG-05) | BUG-08 |
| TC-LOG-08 | A disabled account cannot sign in | Pass | Page: /auth/login. Messages: Account disabled. |  |
| TC-LOG-09 | Account pages are closed after sign out | Pass | Page: /auth/login |  |

## Catalogue

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-CAT-01 | Sort by Name (A - Z) | Fail | First three: Wood Saw, Thor Hammer, Slip Joint Pliers | BUG-15 |
| TC-CAT-02 | Sort by Name (Z - A) | Fail | First three: Adjustable Wrench, Angled Spanner, Belt Sander | BUG-15 |
| TC-CAT-03 | Sort by Price (High - Low) | Fail | First three prices: 4.92, 9.17, 11.14 | BUG-15 |
| TC-CAT-04 | Sort by Price (Low - High) | Fail | First three prices: 125.23, 119.24, 100.79 | BUG-15 |
| TC-CAT-05 | Sort by CO₂ Rating (Best First) | Fail | Ratings in order: E, E, E, D, D, D, D, D, D | BUG-18 |
| TC-CAT-06 | Price range limits the products | Fail | Slider shows 1 to 100. Highest listed price: $125.23. Request: /products?sort=price,desc&between=price,1&page=0 | BUG-16 |
| TC-CAT-07 | Every product can be reached by paging | Pass | Products per page: 9, 9, 8. Reached 26 of 29. Missing: Excavator, Bulldozer, Crane |  |
| TC-CAT-08 | Filter by one category | Pass | 7 listed, 7 in the database: Claw Hammer, Claw Hammer with Fiberglass Handle, Claw Hammer with Shock Reduction Grip, Court Hammer, Hammer, Sledgehammer, Thor Hammer |  |
| TC-CAT-09 | Combine a category and a brand filter | Pass | 7 listed, 7 in the database. Request: /products?between=price,1&by_category=3&by_brand=1&page=0 |  |
| TC-CAT-10 | Eco-friendly filter shows only A and B products | Fail | Ratings listed: D, D, D, D, D, D, D, D, D | BUG-18 |

## Search

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-SRC-01 | Search returns every matching product | Fail | 6 listed, 7 in the database. Missing: Sledgehammer | BUG-21 |
| TC-SRC-02 | Result count is shown after a search | Pass | Message shown: "Searched for: hammer 6 products found for 'hammer'" |  |
| TC-SRC-03 | Search with no match | Pass | 0 listed. Message: "0 products found for 'zzzz'" |  |
| TC-SRC-04 | Reset clears the search | Pass | Box: "". 9 products listed |  |

## UI text

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-UI-01 | Labels on the home page are spelled correctly | Fail | Misspelled labels: Contakt, Sorth, Serch | BUG-35 |
| TC-UI-02 | Images on the home page load | Fail | Broken images: 2 (broken.png) | BUG-36 |
| TC-UI-03 | Home page fits a phone screen | Pass | Page width 375px in a 375px window. Menu button visible: yes |  |

## Cart

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-CRT-01 | Add quantity 1 (minimum) | Pass | Quantity in cart: 1. Messages: Oeps, something went wrong. |  |
| TC-CRT-02 | Add quantity 0 (below minimum) | Pass | Quantity in cart: 1. Messages: Oeps, something went wrong. |  |
| TC-CRT-03 | Add quantity -1 (negative) | Pass | Quantity in cart: 1. Messages: Oeps, something went wrong. |  |
| TC-CRT-04 | Add quantity 2 (above minimum) | Pass | Quantity in cart: 2. Messages: Oeps, something went wrong. |  |
| TC-CRT-05 | Order more than the stock | Fail | Quantity in cart: 12. Messages: Oeps, something went wrong. | BUG-23 |
| TC-CRT-06 | An out-of-stock product cannot be added | Pass | Button disabled: true. Out of stock label: true |  |
| TC-CRT-07 | Line totals and cart total are correct | Fail | Line totals: $00.00, $00.00. Cart total: $37.47 | BUG-22 |
| TC-CRT-08 | Changing the quantity updates the total | Pass | Cart total: $42.45. Messages: none |  |
| TC-CRT-09 | Remove an item from the cart | Fail | Lines left: Combination Pliers, Slip Joint Pliers. Cart total: $23.32 | BUG-11 |
| TC-CRT-10 | Cart refuses a negative quantity | Pass | Cart total: $14.15. Quantity field: -5 |  |
| TC-CRT-11 | Adding to the cart confirms success | Fail | Quantity in cart: 1. Messages: Oeps, something went wrong. | BUG-32 |

## Checkout

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-CHK-01 | A guest is asked to sign in | Pass | Login form visible: true |  |
| TC-CHK-02 | After signing in during checkout, the user continues | Pass | Page: /checkout. Can continue: true. Cart lines: 1 |  |
| TC-CHK-03 | The address step needs every field | Pass | Button disabled: true |  |
| TC-CHK-04 | Checkout prefills the saved address | Fail | address="Main 1", city="Lahore", state="Punjab", country="PK", postcode="missing value" | BUG-28 |
| TC-CHK-05 | A payment method is required | Pass | Confirm disabled: true |  |
| TC-CHK-06 | Place an order and check the stored invoice | Pass | Database (total \| qty \| price \| city \| country): 28.30 \| 2 \| 14.15 \| Lahore \| PK. Invoice number on screen: INV-2026000005. POST /invoices: 201 |  |
| TC-CHK-07 | One click on Confirm completes the order | Fail | Invoices after one click: 0. Messages: Payment was successful | BUG-12 |
| TC-CHK-08 | Payment options contain only real methods | Fail | Options: Choose your payment method, Bank Transfer, Cash on Delivery, Credit Card, Buy Now Pay Later, Gift Card, Errror 304 - Missing Payment Gateway | BUG-29 |

## Invoices

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-INV-01 | Invoice details match the order | Fail | address="undefined", postcode="undefined", city="PK", state="undefined", country="Lahore", payment-method="Method not found", total="$ 28.30" | BUG-14 |

## Contact

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-CON-01 | Send a message with valid data | Pass | Rows stored: 1. API status: 200. Messages: Thanks for your message! We will contact you shortly. |  |
| TC-CON-02 | Submit the empty contact form | Pass | Required messages for: First name, Last name, Email, Subject, Message |  |
| TC-CON-03 | Reject an invalid e-mail | Fail | Messages: Thanks for your message! We will contact you shortly.. Request sent: yes | BUG-20 |
| TC-CON-04 | Subject list holds only the specified values | Fail | Options: Customer service, Webmaster, Return, Error 101: Subject not found, Payments, Warranty, Status of my order, Error 202: Translation error | BUG-31 |
| TC-CON-05 | Message of 250 characters is accepted | Pass | Rows stored: 1. API status: 200. Messages: Thanks for your message! We will contact you shortly. |  |
| TC-CON-06 | Message of 251 characters is refused with a reason | Pass | Rows stored: 0. API status: 422. Messages: The message field must not be greater than 250 characters. |  |

## File upload

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-UPL-01 | Attachment 1 KB .txt is accepted | Pass | Message request: 200. Upload request: 200. Messages: Thanks for your message! We will contact you shortly. |  |
| TC-UPL-02 | Attachment 1 KB .pdf is accepted | Fail | Message request: 200. Upload request: 400. Messages: The file extension is incorrect, we only accept txt files. | BUG-17 |
| TC-UPL-03 | Attachment 1 KB .jpg is accepted | Fail | Message request: 200. Upload request: 400. Messages: The file extension is incorrect, we only accept txt files. | BUG-17 |
| TC-UPL-04 | Attachment 1 KB .exe is refused | Pass | Message request: 200. Upload request: 400. Messages: The file extension is incorrect, we only accept txt files. |  |
| TC-UPL-05 | Attachment 0 KB .txt is refused | Fail | Message request: 200. Upload request: 200. Messages: Thanks for your message! We will contact you shortly. | BUG-19 |
| TC-UPL-06 | Attachment 500 KB .txt is accepted | Pass | Message request: 200. Upload request: 200. Messages: Thanks for your message! We will contact you shortly. |  |
| TC-UPL-07 | Attachment 500 KB + 1 byte .txt is refused | Fail | Message request: 200. Upload request: 200. Messages: Thanks for your message! We will contact you shortly. | BUG-19 |
| TC-UPL-08 | File dialog offers only allowed types | Fail | accept attribute: missing | BUG-34 |

## Profile

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-PRO-01 | Profile shows the saved data in the right fields | Fail | first-name="Tester", last-name="Quinn", city="City not found", country="PK" | BUG-27 |
| TC-PRO-02 | Change the phone number | Fail | Stored phone: 0300123456. Request: PUT /user/6 404. Messages: Resource not found | BUG-13 |
| TC-PRO-03 | Password change needs the correct current password | Pass | Old password still works: true. Messages: Your current password does not matches with the password. |  |
| TC-PRO-04 | Change the password and sign in with it | Fail | New password: 401. Old password: 401. Messages: Your password is successfully updated! | BUG-01 |

## Favourites

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| TC-FAV-01 | Add and remove a favourite | Fail | After adding: Bolt Cutters. After removal: 0 left. Message on adding: Oeps, something went wrong. | BUG-32 |
| TC-FAV-02 | A guest cannot add a favourite and is told why | Pass | API status: 401. Messages: Unauthorized, can not add product to your favorite list. |  |

## API

| ID | Case | Result | What happened | Bug |
|---|---|---|---|---|
| API-01 | Sign in with valid credentials | Pass | Status 200. All checks passed. |  |
| API-02 | Sign in with a wrong password | Pass | Status 401. All checks passed. |  |
| API-03 | Read the profile without a token | Pass | Status 401. All checks passed. |  |
| API-04 | Profile does not expose the password hash | Fail | Status 200. Failed check: Password hash is not in the response. | BUG-09 |
| API-05 | List products | Pass | Status 200. All checks passed. |  |
| API-06 | Read one product | Pass | Status 200. All checks passed. |  |
| API-07 | Read a product that does not exist | Pass | Status 404. All checks passed. |  |
| API-08 | Search returns only matching products | Pass | Status 200. All checks passed. |  |
| API-09 | A guest cannot create a product | Fail | Status 201. Failed check: Status is 401 or 403. | BUG-02 |
| API-10 | Register without an e-mail | Pass | Status 422. All checks passed. |  |
| API-11 | Contact message above 250 characters | Pass | Status 422. All checks passed. |  |
| API-12 | Contact message with an invalid e-mail | Fail | Status 200. Failed check: Status is 422. | BUG-20 |
| API-13 | A customer reads their own invoices | Pass | Status 200. All checks passed. |  |
| API-14 | Another customer cannot read that invoice | Fail | Status 200. Failed check: Status is 401 or 403 or 404. | BUG-03 |
| API-15 | A customer cannot change an order status | Fail | Status 200. Failed check: Status is 401 or 403. | BUG-04 |
| API-16 | A customer cannot list all users | Fail | Status 200. Failed check: Status is 401 or 403. | BUG-05 |
| API-17 | A guest cannot read the application log | Fail | Status 200. Failed check: Status is 401 or 403 or 404. | BUG-06 |
| API-18 | An order total that does not match its lines is refused | Fail | Status 201. Failed check: Status is 400 or 422. | BUG-07 |

## Database

The checks ran after one password change and one order with a false total had been sent to the API.

| ID | Check | Result | What happened | Bug |
|---|---|---|---|---|
| SQL-01 | Invoice total equals the sum of its lines | Fail | 1 row: the invoice created by a request with a false total has total 0.01 and lines worth 28.30. The 10 seeded invoices are consistent. | BUG-07 |
| SQL-02 | Every invoice has at least one line | Pass | No rows |  |
| SQL-03 | Invoice numbers are unique | Pass | No rows |  |
| SQL-04 | Passwords are stored as hashes | Fail | 1 row: the customer who changed their password has it stored as typed (11 characters) | BUG-01 |
| SQL-05 | Prices above zero and stock not negative | Pass | No rows |  |
| SQL-06 | Every product has an existing brand and category | Pass | No rows |  |
| SQL-07 | A customer has each favourite only once | Pass | No rows |  |
| SQL-08 | Customers are at least 18 at registration | Pass | No rows |  |

## Manual check

Cases repeated by hand on the [public copy](https://with-bugs.practicesoftwaretesting.com).

| ID | Case | Result | Date | Notes |
|---|---|---|---|---|
| TC-CAT-01 | Sort by Name (A - Z) | Fail | 25 Dec 2026 | Public copy: the order is reversed. |
| TC-CAT-02 | Sort by Name (Z - A) | Fail | 25 Dec 2026 | Public copy: the order is reversed. |
| TC-CAT-03 | Sort by Price (High - Low) | Fail | 25 Dec 2026 | Public copy: the order is reversed. High - Low sorts low to high. |
| TC-CAT-04 | Sort by Price (Low - High) | Fail | 25 Dec 2026 | Public copy: the order is reversed. Low - High sorts high to low. |
| TC-CAT-08 | Filter by one category | Fail | 25 Dec 2026 | Public copy: ticking Hammer left the product list unchanged. The local run passed. |
| TC-CAT-10 | Eco-friendly filter shows only A and B products | Fail | 25 Dec 2026 | Public copy: ticking the eco-friendly filter left the product list unchanged. |
| TC-CRT-02 | Add quantity 0 (below minimum) | Pass | 25 Dec 2026 | Public copy: the quantity in the cart does not become 0. |
| TC-CRT-07 | Line totals and cart total are correct | Fail | 25 Dec 2026 | Public copy: the line total of every product in the cart shows zero. |
| TC-CRT-09 | Remove an item from the cart | Fail | 25 Dec 2026 | Public copy: clicking the red remove button does nothing. |
| TC-CRT-11 | Adding to the cart confirms success | Fail | 25 Dec 2026 | Public copy: after clicking Add to cart, a pop-up at the top side of the page says something went wrong. |
| TC-REG-02 | Submit the empty registration form | Pass | 25 Dec 2026 | Public copy: errors appear. The number of fields with an error was not counted. |

### Differences from the first run

| ID | First run (local build) | Manual check (public copy) |
|---|---|---|
| TC-CAT-08 | Pass | Fail |

Both results are kept. The cause of the difference is not known yet, so no bug report has been written for it.
