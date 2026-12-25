# Test cases

Each case lists what to do and what should happen. Results are in [execution-results.md](execution-results.md). The same cases are in the [workbook](../toolshop-test-workbook.xlsx).

## Registration

### TC-REG-01: Register with valid data

- **Requirement:** DR-01
- **Technique:** Functional (positive)
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** dob 1990-05-05, unique e-mail, 11-character password

1. Open Sign in > Register your account
2. Fill every field with valid data
3. Click Register

**Expected:** Account is created, one matching row exists in users, and the login page opens

### TC-REG-02: Submit the empty registration form

- **Requirement:** DR-01
- **Technique:** Negative
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** All fields empty

1. Open the registration page
2. Click Register without typing anything

**Expected:** A required message appears for each of the 11 mandatory fields and nothing is sent

### TC-REG-03: Reject e-mail with no @

- **Requirement:** DR-01
- **Technique:** Equivalence partitioning
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** plainaddress

1. Open the registration page
2. Fill valid data, but use the e-mail below
3. Click Register

**Expected:** An e-mail format error appears and no account is created

### TC-REG-04: Reject e-mail with no domain

- **Requirement:** DR-01
- **Technique:** Equivalence partitioning
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** user@

1. Open the registration page
2. Fill valid data, but use the e-mail below
3. Click Register

**Expected:** An e-mail format error appears and no account is created

### TC-REG-05: Reject e-mail with no top-level domain

- **Requirement:** DR-01
- **Technique:** Equivalence partitioning
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** user@example

1. Open the registration page
2. Fill valid data, but use the e-mail below
3. Click Register

**Expected:** An e-mail format error appears and no account is created

### TC-REG-06: Reject an e-mail that is already registered

- **Requirement:** DR-01
- **Technique:** Negative
- **Priority:** High
- **Precondition:** customer@practicesoftwaretesting.com exists
- **Test data:** customer@practicesoftwaretesting.com

1. Open the registration page
2. Fill valid data with the existing e-mail
3. Click Register

**Expected:** A clear message says the e-mail is already in use, without revealing anything about that account; no second row is created

### TC-REG-07: Password of 9 characters is rejected

- **Requirement:** DR-02
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Rule shown by the form: 10 to 40 characters
- **Test data:** 9-character password

1. Open the registration page
2. Fill valid data with a password of the given length
3. Click Register

**Expected:** Account is not created and the length rule is shown

### TC-REG-08: Password of 10 characters is accepted

- **Requirement:** DR-02
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Rule shown by the form: 10 to 40 characters
- **Test data:** 10-character password

1. Open the registration page
2. Fill valid data with a password of the given length
3. Click Register

**Expected:** Account is created

### TC-REG-09: Password of 40 characters is accepted

- **Requirement:** DR-02
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Rule shown by the form: 10 to 40 characters
- **Test data:** 40-character password

1. Open the registration page
2. Fill valid data with a password of the given length
3. Click Register

**Expected:** Account is created

### TC-REG-10: Password of 41 characters is rejected

- **Requirement:** DR-02
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Rule shown by the form: 10 to 40 characters
- **Test data:** 41-character password

1. Open the registration page
2. Fill valid data with a password of the given length
3. Click Register

**Expected:** Account is not created and the length rule is shown

### TC-REG-11: Reject a date of birth in the future

- **Requirement:** DR-01
- **Technique:** Negative
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** 2035-01-01

1. Open the registration page
2. Fill valid data with the date below
3. Click Register

**Expected:** An error is shown and no account is created

### TC-REG-12: Reject an impossible calendar date

- **Requirement:** DR-01
- **Technique:** Negative
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** 1990-02-31

1. Open the registration page
2. Fill valid data with the date below
3. Click Register

**Expected:** A date error is shown and no account is created

### TC-REG-13: Accept common real names

- **Requirement:** DR-01
- **Technique:** Equivalence partitioning
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** First name Anne-Marie, last name O'Brien

1. Open the registration page
2. Fill valid data with the names below
3. Click Register

**Expected:** Account is created

## Login

### TC-LOG-01: Sign in with valid credentials

- **Requirement:** US3370
- **Technique:** Functional (positive)
- **Priority:** High
- **Precondition:** A registered customer
- **Test data:** New customer account

1. Open Sign in
2. Enter valid e-mail and password
3. Click Login

**Expected:** My account opens and the menu shows the customer name

### TC-LOG-02: Sign in with a wrong password

- **Requirement:** US3370
- **Technique:** Negative
- **Priority:** High
- **Precondition:** A registered customer
- **Test data:** Password: wrong-pass

1. Open Sign in
2. Enter a valid e-mail and a wrong password
3. Click Login

**Expected:** Error "Invalid email or password"; the user stays on login

### TC-LOG-03: Submit the empty login form

- **Requirement:** US3370
- **Technique:** Negative
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** Both fields empty

1. Open Sign in
2. Click Login

**Expected:** Each field says it is required and no request is sent

### TC-LOG-04: Correct password works after two failures

- **Requirement:** US3370
- **Technique:** State transition
- **Priority:** High
- **Precondition:** A registered customer with 0 failed attempts
- **Test data:** 2 wrong, then correct

1. Enter a wrong password twice
2. Enter the correct password

**Expected:** The user is signed in (US3370 UC2)

### TC-LOG-05: Account locks after three failures

- **Requirement:** US3370
- **Technique:** State transition
- **Priority:** High
- **Precondition:** A registered customer with 0 failed attempts
- **Test data:** 4 wrong attempts

1. Enter a wrong password three times
2. Try a fourth time with a wrong password

**Expected:** Message "User is locked - Login not possible!" and the user stays on login (US3370 UC1)

### TC-LOG-06: A locked account rejects the correct password

- **Requirement:** US3370
- **Technique:** State transition
- **Priority:** High
- **Precondition:** A customer with 3 failed attempts
- **Test data:** 3 wrong, then correct

1. Enter a wrong password three times
2. Enter the correct password

**Expected:** Login is refused with the locked message

### TC-LOG-07: A successful login resets the failure counter

- **Requirement:** US3370
- **Technique:** State transition
- **Priority:** Medium
- **Precondition:** A registered customer
- **Test data:** 2 wrong, then correct

1. Fail twice, then sign in correctly
2. Read failed_login_attempts for the user

**Expected:** failed_login_attempts is 0, because only consecutive failures count

### TC-LOG-08: A disabled account cannot sign in

- **Requirement:** US6120
- **Technique:** Functional (negative)
- **Priority:** High
- **Precondition:** Customer with users.enabled = 0 (set by SQL)
- **Test data:** Disabled customer

1. Enter the correct e-mail and password
2. Click Login

**Expected:** Login is refused with "Account disabled."

### TC-LOG-09: Account pages are closed after sign out

- **Requirement:** DR-03
- **Technique:** Security
- **Priority:** High
- **Precondition:** Signed in customer

1. Click Sign out
2. Open /account directly

**Expected:** The login page opens

## Catalogue

### TC-CAT-01: Sort by Name (A - Z)

- **Requirement:** DR-04
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Name (A - Z)

1. Open the home page
2. Choose "Name (A - Z)" in the sort list

**Expected:** Products are listed A to Z

### TC-CAT-02: Sort by Name (Z - A)

- **Requirement:** DR-04
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Name (Z - A)

1. Open the home page
2. Choose "Name (Z - A)" in the sort list

**Expected:** Products are listed Z to A

### TC-CAT-03: Sort by Price (High - Low)

- **Requirement:** DR-04
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Price (High - Low)

1. Open the home page
2. Choose "Price (High - Low)" in the sort list

**Expected:** Highest price first

### TC-CAT-04: Sort by Price (Low - High)

- **Requirement:** DR-04
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Price (Low - High)

1. Open the home page
2. Choose "Price (Low - High)" in the sort list

**Expected:** Lowest price first

### TC-CAT-05: Sort by CO₂ Rating (Best First)

- **Requirement:** DR-04
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** CO₂ Rating (Best First)

1. Open the home page
2. Choose "CO₂ Rating (Best First)" in the sort list

**Expected:** Rating A products come before B, C, D and E

### TC-CAT-06: Price range limits the products

- **Requirement:** DR-05
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Slider at its default 1 to 100

1. Open the home page
2. Read the default range on the slider
3. Compare with the listed products and the request

**Expected:** Only products from $1 to $100 are requested and listed

### TC-CAT-07: Every product can be reached by paging

- **Requirement:** DR-06
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page; 29 products in the database

1. Open the home page
2. Scroll to the end of the product list
3. Use the page controls to reach the remaining products

**Expected:** All 26 products that are not rentals can be reached (rentals have their own page)

### TC-CAT-08: Filter by one category

- **Requirement:** DR-05
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Category Hammer

1. Open the home page
2. Tick Hammer

**Expected:** Only products of that category are listed

### TC-CAT-09: Combine a category and a brand filter

- **Requirement:** DR-05
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** Hammer + Brand name 1

1. Tick Hammer
2. Tick Brand name 1

**Expected:** Only products matching both filters are listed

### TC-CAT-10: Eco-friendly filter shows only A and B products

- **Requirement:** DR-05
- **Technique:** Functional
- **Priority:** Medium
- **Precondition:** Home page; the badge logic marks eco products

1. Tick Show only eco-friendly products

**Expected:** Listed products all have CO₂ rating A or B

## Search

### TC-SRC-01: Search returns every matching product

- **Requirement:** ISSUE-1200
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Home page
- **Test data:** hammer

1. Type the term in Search
2. Click the search button

**Expected:** All products with hammer in the name are listed

### TC-SRC-02: Result count is shown after a search

- **Requirement:** ISSUE-1200
- **Technique:** Requirement validation
- **Priority:** Medium
- **Precondition:** Home page
- **Test data:** hammer

1. Search for the term
2. Read the message above the results

**Expected:** A message in the form "7 products found for 'hammer'" is shown

### TC-SRC-03: Search with no match

- **Requirement:** ISSUE-1200
- **Technique:** Negative
- **Priority:** Medium
- **Precondition:** Home page
- **Test data:** zzzz

1. Search for the term

**Expected:** The user is told that no products were found

### TC-SRC-04: Reset clears the search

- **Requirement:** ISSUE-1200
- **Technique:** Functional
- **Priority:** Low
- **Precondition:** A search has been run
- **Test data:** hammer

1. Click X next to the search box

**Expected:** The box is empty and the full list is back

## UI text

### TC-UI-01: Labels on the home page are spelled correctly

- **Requirement:** DR-07
- **Technique:** Exploratory
- **Priority:** Low
- **Precondition:** Home page

1. Read the menu and the filter panel

**Expected:** All visible labels are correct English

### TC-UI-02: Images on the home page load

- **Requirement:** DR-07
- **Technique:** Exploratory
- **Priority:** Medium
- **Precondition:** Home page

1. Look at the logo, the search heading and the product cards

**Expected:** No broken images

### TC-UI-03: Home page fits a phone screen

- **Requirement:** DR-07
- **Technique:** Responsive check
- **Priority:** Medium
- **Precondition:** Window 375 px wide
- **Test data:** 375 x 812

1. Open the home page at 375 x 812
2. Check for sideways scrolling

**Expected:** No horizontal scrolling and the menu is reachable

## Cart

### TC-CRT-01: Add quantity 1 (minimum)

- **Requirement:** DR-08
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Empty cart, Combination Pliers page
- **Test data:** 1

1. Set the quantity
2. Click Add to cart

**Expected:** Cart holds 1

### TC-CRT-02: Add quantity 0 (below minimum)

- **Requirement:** DR-08
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Empty cart, Combination Pliers page
- **Test data:** 0

1. Set the quantity
2. Click Add to cart

**Expected:** Quantity below 1 is never added; it is refused or corrected to 1

### TC-CRT-03: Add quantity -1 (negative)

- **Requirement:** DR-08
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Empty cart, Combination Pliers page
- **Test data:** -1

1. Set the quantity
2. Click Add to cart

**Expected:** Quantity below 1 is never added; it is refused or corrected to 1

### TC-CRT-04: Add quantity 2 (above minimum)

- **Requirement:** DR-08
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Empty cart, Combination Pliers page
- **Test data:** 2

1. Set the quantity
2. Click Add to cart

**Expected:** Cart holds 2

### TC-CRT-05: Order more than the stock

- **Requirement:** DR-08
- **Technique:** Boundary value analysis
- **Priority:** Medium
- **Precondition:** Combination Pliers has 11 in stock
- **Test data:** 12

1. Set quantity to 12
2. Click Add to cart

**Expected:** The shop refuses or warns that only 11 are available

### TC-CRT-06: An out-of-stock product cannot be added

- **Requirement:** DR-08
- **Technique:** Negative
- **Priority:** High
- **Precondition:** Long Nose Pliers has 0 in stock
- **Test data:** Product 4

1. Open Long Nose Pliers
2. Try to click Add to cart

**Expected:** Add to cart is disabled and Out of stock is shown

### TC-CRT-07: Line totals and cart total are correct

- **Requirement:** DR-09
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Cart with 2 x Combination Pliers ($14.15) and 1 x Slip Joint Pliers ($9.17)

1. Open the cart
2. Read each line total and the cart total

**Expected:** Line totals $28.30 and $9.17; cart total $37.47

### TC-CRT-08: Changing the quantity updates the total

- **Requirement:** DR-09
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Cart with 1 x Combination Pliers
- **Test data:** 3

1. Open the cart
2. Change the quantity to 3 and leave the field

**Expected:** Cart total is $42.45

### TC-CRT-09: Remove an item from the cart

- **Requirement:** DR-09
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Cart with two different products

1. Open the cart
2. Click the red remove button on the second line

**Expected:** The line disappears and the total drops to $14.15

### TC-CRT-10: Cart refuses a negative quantity

- **Requirement:** DR-08
- **Technique:** Boundary value analysis
- **Priority:** Medium
- **Precondition:** Cart with 1 x Combination Pliers
- **Test data:** -5

1. Open the cart
2. Type -5 as the quantity and leave the field

**Expected:** The change is refused and the total never goes below zero

### TC-CRT-11: Adding to the cart confirms success

- **Requirement:** DR-08
- **Technique:** Exploratory
- **Priority:** Medium
- **Precondition:** Empty cart, Combination Pliers page
- **Test data:** 1

1. Click Add to cart
2. Read the message at the top right of the page

**Expected:** The product is added and the message confirms it

## Checkout

### TC-CHK-01: A guest is asked to sign in

- **Requirement:** US3411
- **Technique:** Requirement validation
- **Priority:** High
- **Precondition:** Not signed in, one product in the cart

1. Open the cart
2. Click Proceed to checkout

**Expected:** The login form is shown inside checkout (US3411 UC1)

### TC-CHK-02: After signing in during checkout, the user continues

- **Requirement:** US3411
- **Technique:** Requirement validation
- **Priority:** High
- **Precondition:** Not signed in, one product in the cart
- **Test data:** New customer account

1. Click Proceed to checkout
2. Sign in with a valid account

**Expected:** The user stays in checkout with the cart kept and can go on (US3411 UC1)

### TC-CHK-03: The address step needs every field

- **Requirement:** DR-10
- **Technique:** Negative
- **Priority:** High
- **Precondition:** Signed in, at the address step
- **Test data:** City empty

1. Clear the city
2. Look at the Proceed button

**Expected:** The button stays disabled

### TC-CHK-04: Checkout prefills the saved address

- **Requirement:** DR-10
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Signed in customer registered with Main 1, Lahore, Punjab, PK, 54000

1. Go to the address step
2. Compare each field with the account

**Expected:** Every field matches the account

### TC-CHK-05: A payment method is required

- **Requirement:** DR-10
- **Technique:** Negative
- **Priority:** High
- **Precondition:** Signed in, at the payment step
- **Test data:** No method chosen

1. Fill account name and number only
2. Look at Confirm

**Expected:** Confirm stays disabled

### TC-CHK-06: Place an order and check the stored invoice

- **Requirement:** DR-10
- **Technique:** End to end
- **Priority:** High
- **Precondition:** Signed in, cart with 2 x Combination Pliers
- **Test data:** Quinn Tester, 123456

1. Go through all checkout steps
2. Pay by Bank Transfer and confirm
3. Read the new invoice in the database

**Expected:** A confirmation with an invoice number is shown; the database holds one invoice of 28.30 with one line of quantity 2

### TC-CHK-07: One click on Confirm completes the order

- **Requirement:** DR-10
- **Technique:** Usability
- **Priority:** Medium
- **Precondition:** Signed in, at the payment step with valid data
- **Test data:** Bank Transfer

1. Click Confirm once
2. Check whether an order exists

**Expected:** The order is placed after one click

### TC-CHK-08: Payment options contain only real methods

- **Requirement:** DR-10
- **Technique:** Negative
- **Priority:** High
- **Precondition:** At the payment step

1. Open the payment method list

**Expected:** No error entries in the list

## Invoices

### TC-INV-01: Invoice details match the order

- **Requirement:** DR-11
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Customer with one order of 2 x Combination Pliers, billed to Main 1, Lahore, Punjab, PK

1. Open My account > Invoices
2. Open Details

**Expected:** Address, city, state, country, payment method and lines match the order

## Contact

### TC-CON-01: Send a message with valid data

- **Requirement:** US3424
- **Technique:** Functional (positive)
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** Subject Webmaster, 60-character message

1. Open Contact
2. Fill all fields
3. Click Send

**Expected:** The message is stored once and a thank-you is shown

### TC-CON-02: Submit the empty contact form

- **Requirement:** US3424 ACC3
- **Technique:** Negative
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** All fields empty

1. Open Contact
2. Click Send

**Expected:** A required message appears for each of the 5 mandatory fields

### TC-CON-03: Reject an invalid e-mail

- **Requirement:** US3424 ACC4
- **Technique:** Equivalence partitioning
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** user@@example

1. Fill the form with the e-mail below
2. Click Send

**Expected:** An e-mail format error is shown and nothing is sent

### TC-CON-04: Subject list holds only the specified values

- **Requirement:** US3424 ACC5
- **Technique:** Requirement validation
- **Priority:** Medium
- **Precondition:** Not signed in

1. Open Contact
2. Open the subject list

**Expected:** Only Customer Service, Webmaster, General and Info

### TC-CON-05: Message of 250 characters is accepted

- **Requirement:** US3424
- **Technique:** Boundary value analysis
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** 250 characters

1. Fill the form with a message of the given length
2. Click Send

**Expected:** The message is stored

### TC-CON-06: Message of 251 characters is refused with a reason

- **Requirement:** US3424
- **Technique:** Boundary value analysis
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** 251 characters

1. Fill the form with a message of the given length
2. Click Send

**Expected:** A clear length message is shown and nothing is stored

## File upload

### TC-UPL-01: Attachment 1 KB .txt is accepted

- **Requirement:** US6100
- **Technique:** Equivalence partitioning
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 1 KB .txt

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** The message is sent and no file error is shown

### TC-UPL-02: Attachment 1 KB .pdf is accepted

- **Requirement:** US6100
- **Technique:** Equivalence partitioning
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 1 KB .pdf

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** The message is sent and no file error is shown

### TC-UPL-03: Attachment 1 KB .jpg is accepted

- **Requirement:** US6100
- **Technique:** Equivalence partitioning
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 1 KB .jpg

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** The message is sent and no file error is shown

### TC-UPL-04: Attachment 1 KB .exe is refused

- **Requirement:** US6100
- **Technique:** Equivalence partitioning
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 1 KB .exe

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** The file is refused and an error describes the problem

### TC-UPL-05: Attachment 0 KB .txt is refused

- **Requirement:** US6100
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 0 KB .txt

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** An error describes the problem and the message is not sent

### TC-UPL-06: Attachment 500 KB .txt is accepted

- **Requirement:** US6100
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 500 KB .txt

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** The message is sent and no file error is shown

### TC-UPL-07: Attachment 500 KB + 1 byte .txt is refused

- **Requirement:** US6100
- **Technique:** Boundary value analysis
- **Priority:** High
- **Precondition:** Not signed in
- **Test data:** 500 KB + 1 byte .txt

1. Fill the contact form
2. Attach the file
3. Click Send

**Expected:** An error describes the problem and the message is not sent

### TC-UPL-08: File dialog offers only allowed types

- **Requirement:** US6100 ACC3
- **Technique:** Requirement validation
- **Priority:** Medium
- **Precondition:** Contact page

1. Inspect the file field

**Expected:** The field limits the dialog to txt, pdf and jpg

## Profile

### TC-PRO-01: Profile shows the saved data in the right fields

- **Requirement:** DR-12
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Customer Quinn Tester

1. Open My account > Profile

**Expected:** First name Quinn, last name Tester, city Lahore

### TC-PRO-02: Change the phone number

- **Requirement:** DR-12
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Signed in customer
- **Test data:** 0987654321

1. Open Profile
2. Change the phone and click Update Profile
3. Read users.phone

**Expected:** The new number is stored and a success message is shown

### TC-PRO-03: Password change needs the correct current password

- **Requirement:** DR-13
- **Technique:** Negative
- **Priority:** High
- **Precondition:** Signed in customer
- **Test data:** wrong / Newpass-01x

1. Enter a wrong current password
2. Enter a valid new password twice
3. Click Change Password

**Expected:** The change is refused with a clear message

### TC-PRO-04: Change the password and sign in with it

- **Requirement:** DR-13
- **Technique:** Functional
- **Priority:** High
- **Precondition:** Signed in customer
- **Test data:** Newpass-01x

1. Enter the current password and a new one twice
2. Click Change Password
3. Sign in with the new password

**Expected:** The new password works and the old one does not

## Favourites

### TC-FAV-01: Add and remove a favourite

- **Requirement:** DR-14
- **Technique:** Functional
- **Priority:** Medium
- **Precondition:** Signed in customer without favourites
- **Test data:** Product 3

1. Open Bolt Cutters and click Add to favourites
2. Open Favorites
3. Remove it

**Expected:** The product appears in Favorites and disappears after removal, and a message confirms adding it

### TC-FAV-02: A guest cannot add a favourite and is told why

- **Requirement:** DR-14
- **Technique:** Negative
- **Priority:** Medium
- **Precondition:** Not signed in
- **Test data:** Product 3

1. Open Bolt Cutters
2. Click Add to favourites

**Expected:** The favourite is not saved and a message explains why

## API

The requests and checks are in the [Postman collection](../api/toolshop.postman_collection.json).

| ID | Case | Request | Expected |
|---|---|---|---|
| API-01 | Sign in with valid credentials | `POST /users/login` | 200 and an access token |
| API-02 | Sign in with a wrong password | `POST /users/login` | 401 and no token |
| API-03 | Read the profile without a token | `GET /users/me` | 401 |
| API-04 | Profile does not expose the password hash | `GET /users/me` | 200 with the profile, without the password hash |
| API-05 | List products | `GET /products` | 200, paginated, every product has id, name and price above 0 |
| API-06 | Read one product | `GET /products/{{productId}}` | 200 with brand and category, below 2 seconds |
| API-07 | Read a product that does not exist | `GET /products/99999999` | 404 |
| API-08 | Search returns only matching products | `GET /products/search?q=pliers` | 200 and every result contains "pliers" |
| API-09 | A guest cannot create a product | `POST /products` | 401 or 403 |
| API-10 | Register without an e-mail | `POST /users/register` | 422 naming the e-mail field |
| API-11 | Contact message above 250 characters | `POST /messages` | 422 |
| API-12 | Contact message with an invalid e-mail | `POST /messages` | 422 |
| API-13 | A customer reads their own invoices | `GET /invoices` | 200 and at least one invoice |
| API-14 | Another customer cannot read that invoice | `GET /invoices/{{invoiceId}}` | 401, 403 or 404 |
| API-15 | A customer cannot change an order status | `PUT /invoices/{{invoiceId}}/status` | 401 or 403 |
| API-16 | A customer cannot list all users | `GET /users` | 401 or 403 |
| API-17 | A guest cannot read the application log | `GET /logs/laravel.log` | 401, 403 or 404 |
| API-18 | An order total that does not match its lines is refused | `POST /invoices` | 400 or 422 |

## Database

The queries are in [data-checks.sql](../sql/data-checks.sql). Each one lists offending rows, so no rows means the check passes.

| ID | Check | Requirement |
|---|---|---|
| SQL-01 | Invoice total equals the sum of its lines | DR-09 |
| SQL-02 | Every invoice has at least one line | DR-09 |
| SQL-03 | Invoice numbers are unique | DR-11 |
| SQL-04 | Passwords are stored as hashes | US3206 |
| SQL-05 | Prices above zero and stock not negative | DR-08 |
| SQL-06 | Every product has an existing brand and category | DR-06 |
| SQL-07 | A customer has each favourite only once | DR-14 |
| SQL-08 | Customers are at least 18 at registration | DR-01 |
