# Bug reports

36 bugs: 4 Critical, 13 High, 14 Medium and 5 Low. All were seen on the local build described in the [test plan](test-plan.md), and all are open.

| ID | Title | Severity | Priority | Area |
|---|---|---|---|---|
| [BUG-01](#bug-01) | Changing the password stores it in plain text and locks the customer out | Critical | P1 | Profile |
| [BUG-02](#bug-02) | Anyone can create products without signing in | Critical | P1 | API |
| [BUG-03](#bug-03) | A customer can read another customer's invoice | Critical | P1 | API |
| [BUG-04](#bug-04) | A customer can change the status of another customer's order | Critical | P1 | API |
| [BUG-05](#bug-05) | A customer can list all users | High | P1 | API |
| [BUG-06](#bug-06) | The application log is public | High | P1 | API |
| [BUG-07](#bug-07) | The API accepts an order total that does not match its lines | High | P1 | API |
| [BUG-08](#bug-08) | Accounts are never locked after failed sign ins | High | P1 | Login |
| [BUG-09](#bug-09) | The profile API returns the password hash | High | P1 | API |
| [BUG-10](#bug-10) | Registering a known e-mail reveals a password hint | High | P1 | Registration |
| [BUG-11](#bug-11) | Items cannot be removed from the cart | High | P1 | Cart |
| [BUG-12](#bug-12) | An order is not placed after "Payment was successful" | High | P1 | Checkout |
| [BUG-13](#bug-13) | Profile changes cannot be saved | High | P1 | Profile |
| [BUG-14](#bug-14) | Invoice details show wrong and missing billing data | High | P1 | Invoices |
| [BUG-15](#bug-15) | Sorting by name and by price is reversed | High | P2 | Catalogue |
| [BUG-16](#bug-16) | The price range ignores its upper limit | High | P2 | Catalogue |
| [BUG-17](#bug-17) | PDF and JPG attachments are refused | High | P2 | File upload |
| [BUG-18](#bug-18) | Eco-friendly filter and CO₂ sorting are reversed | Medium | P2 | Catalogue |
| [BUG-19](#bug-19) | File size limits are not enforced | Medium | P2 | File upload |
| [BUG-20](#bug-20) | The contact form accepts an invalid e-mail | Medium | P2 | Contact |
| [BUG-21](#bug-21) | Search misses products where the term is part of a word | Medium | P2 | Search |
| [BUG-22](#bug-22) | Line totals in the cart always show $00.00 | Medium | P2 | Cart |
| [BUG-23](#bug-23) | More items than the stock can be added | Medium | P2 | Cart |
| [BUG-24](#bug-24) | A 9-character password is accepted although the form asks for 10 | Medium | P3 | Registration |
| [BUG-25](#bug-25) | Names with a hyphen or an apostrophe are refused | Medium | P2 | Registration |
| [BUG-26](#bug-26) | The menu shows "User Data not found" instead of the customer name | Medium | P2 | Login |
| [BUG-27](#bug-27) | The profile swaps first and last name and does not show the city | Medium | P2 | Profile |
| [BUG-28](#bug-28) | Checkout does not prefill the saved postcode | Medium | P3 | Checkout |
| [BUG-29](#bug-29) | The payment list offers "Errror 304 - Missing Payment Gateway" | Medium | P3 | Checkout |
| [BUG-30](#bug-30) | Country and State labels are swapped on the registration page | Medium | P3 | Registration |
| [BUG-31](#bug-31) | The subject list does not match the specification and contains error texts | Low | P3 | Contact |
| [BUG-32](#bug-32) | Adding to the cart or to favourites shows an error although it works | Medium | P2 | Cart |
| [BUG-33](#bug-33) | The empty login form is sent to the server | Low | P4 | Login |
| [BUG-34](#bug-34) | The file dialog is not limited to the allowed types | Low | P4 | File upload |
| [BUG-35](#bug-35) | Spelling mistakes on the home page | Low | P4 | UI text |
| [BUG-36](#bug-36) | Logo and search icon are broken images | Low | P4 | UI text |

<a id="bug-01"></a>

## BUG-01: Changing the password stores it in plain text and locks the customer out

**Severity:** Critical | **Priority:** P1 | **Area:** Profile | **Found by:** TC-PRO-04, SQL-04

**Steps**

1. Sign in as a customer
2. Open My account > Profile
3. Enter the current password and a new one twice, then click Change Password
4. Sign out and sign in with the new password

**Expected:** The new password is stored as a hash and works at the next sign in.

**Actual:** "Your password is successfully updated!" appears, but neither the new nor the old password works (401). The users table holds the new password as typed.

![Screenshot for BUG-01](../evidence/TC-PRO-04.jpg)

<a id="bug-02"></a>

## BUG-02: Anyone can create products without signing in

**Severity:** Critical | **Priority:** P1 | **Area:** API | **Found by:** API-09

**Steps**

1. Without a token, send POST /products with a valid product body

**Expected:** 401 or 403.

**Actual:** 201 Created. The product is saved.

<a id="bug-03"></a>

## BUG-03: A customer can read another customer's invoice

**Severity:** Critical | **Priority:** P1 | **Area:** API | **Found by:** API-14

**Steps**

1. Sign in as customer and note an invoice id from GET /invoices
2. Sign in as customer2
3. Send GET /invoices/{id} with the token of customer2

**Expected:** 401, 403 or 404.

**Actual:** 200 with the billing address and payment details of the other customer.

<a id="bug-04"></a>

## BUG-04: A customer can change the status of another customer's order

**Severity:** Critical | **Priority:** P1 | **Area:** API | **Found by:** API-15

**Steps**

1. Sign in as customer2
2. Send PUT /invoices/{id}/status for an invoice of customer, with status ON_HOLD

**Expected:** 401 or 403.

**Actual:** 200. The order status becomes ON_HOLD in the database.

<a id="bug-05"></a>

## BUG-05: A customer can list all users

**Severity:** High | **Priority:** P1 | **Area:** API | **Found by:** API-16

**Steps**

1. Sign in as customer
2. Send GET /users with that token

**Expected:** 401 or 403.

**Actual:** 200 with the user list.

<a id="bug-06"></a>

## BUG-06: The application log is public

**Severity:** High | **Priority:** P1 | **Area:** API | **Found by:** API-17

**Steps**

1. Without a token, open GET /logs/laravel.log

**Expected:** 401, 403 or 404.

**Actual:** 200. The log is returned and contains customer e-mail addresses.

<a id="bug-07"></a>

## BUG-07: The API accepts an order total that does not match its lines

**Severity:** High | **Priority:** P1 | **Area:** API | **Found by:** API-18, SQL-01

**Steps**

1. Sign in as customer
2. Send POST /invoices with one line of 2 x 14.15 and total 0.01

**Expected:** The server calculates the total itself or refuses the request.

**Actual:** 201. The invoice is stored with a total of 0.01.

<a id="bug-08"></a>

## BUG-08: Accounts are never locked after failed sign ins

**Severity:** High | **Priority:** P1 | **Area:** Login | **Found by:** TC-LOG-05, TC-LOG-06

**Steps**

1. Enter a wrong password for the same customer three times
2. Try a fourth time

**Expected:** "User is locked - Login not possible!" (US3370 UC1).

**Actual:** "Invalid email or password" every time. failed_login_attempts stays 0, and the correct password still works after three failures.

**Note:** TC-LOG-07 is blocked by this bug.

![Screenshot for BUG-08](../evidence/TC-LOG-05.jpg)

<a id="bug-09"></a>

## BUG-09: The profile API returns the password hash

**Severity:** High | **Priority:** P1 | **Area:** API | **Found by:** API-04

**Steps**

1. Sign in as customer
2. Send GET /users/me

**Expected:** Profile data without the password field.

**Actual:** The response contains the password hash.

<a id="bug-10"></a>

## BUG-10: Registering a known e-mail reveals a password hint

**Severity:** High | **Priority:** P1 | **Area:** Registration | **Found by:** TC-REG-06

**Steps**

1. Register with customer@practicesoftwaretesting.com

**Expected:** A neutral message that the e-mail is already in use.

**Actual:** "User already registered - Your password hint is: Name of your cat!"

![Screenshot for BUG-10](../evidence/TC-REG-06.jpg)

<a id="bug-11"></a>

## BUG-11: Items cannot be removed from the cart

**Severity:** High | **Priority:** P1 | **Area:** Cart | **Found by:** TC-CRT-09

**Steps**

1. Add two products
2. Open the cart
3. Click the red button on a line

**Expected:** The line disappears and the total drops.

**Actual:** Nothing happens. Both lines and the total stay.

![Screenshot for BUG-11](../evidence/TC-CRT-09.jpg)

<a id="bug-12"></a>

## BUG-12: An order is not placed after "Payment was successful"

**Severity:** High | **Priority:** P1 | **Area:** Checkout | **Found by:** TC-CHK-07

**Steps**

1. Go through checkout to the payment step
2. Fill in valid data and click Confirm once

**Expected:** The order is placed, or the page clearly says that one more step is needed.

**Actual:** "Payment was successful" appears but no invoice exists. The order is created only when Confirm is clicked again.

![Screenshot for BUG-12](../evidence/TC-CHK-07.jpg)

<a id="bug-13"></a>

## BUG-13: Profile changes cannot be saved

**Severity:** High | **Priority:** P1 | **Area:** Profile | **Found by:** TC-PRO-02

**Steps**

1. Open Profile
2. Change the phone number and click Update Profile

**Expected:** The change is stored and confirmed.

**Actual:** "Resource not found". The page calls PUT /user/{id}, which returns 404. The API route is /users/{id}.

![Screenshot for BUG-13](../evidence/TC-PRO-02.jpg)

<a id="bug-14"></a>

## BUG-14: Invoice details show wrong and missing billing data

**Severity:** High | **Priority:** P1 | **Area:** Invoices | **Found by:** TC-INV-01

**Steps**

1. Place an order billed to Main 1, Lahore, Punjab, PK, paid by Bank Transfer
2. Open the invoice details

**Expected:** The billing address and payment method match the order.

**Actual:** Address, postcode and state show "undefined", city and country are swapped, and the payment method shows "Method not found".

![Screenshot for BUG-14](../evidence/TC-INV-01.jpg)

<a id="bug-15"></a>

## BUG-15: Sorting by name and by price is reversed

**Severity:** High | **Priority:** P2 | **Area:** Catalogue | **Found by:** TC-CAT-01, TC-CAT-02, TC-CAT-03, TC-CAT-04

**Steps**

1. Open the home page
2. Choose Name (A - Z)
3. Repeat for the other name and price options

**Expected:** The order matches the label.

**Actual:** A - Z lists Z to A and the other way round. High - Low starts with the cheapest product and Low - High with the most expensive.

![Screenshot for BUG-15](../evidence/TC-CAT-03.jpg)

<a id="bug-16"></a>

## BUG-16: The price range ignores its upper limit

**Severity:** High | **Priority:** P2 | **Area:** Catalogue | **Found by:** TC-CAT-06

**Steps**

1. Open the home page and leave the price slider at 1 to 100
2. Sort so the most expensive product comes first

**Expected:** No product above $100.

**Actual:** A product for $125.23 is listed. The request sends between=price,1 without the upper value.

![Screenshot for BUG-16](../evidence/TC-CAT-06.jpg)

<a id="bug-17"></a>

## BUG-17: PDF and JPG attachments are refused

**Severity:** High | **Priority:** P2 | **Area:** File upload | **Found by:** TC-UPL-02, TC-UPL-03

**Steps**

1. Fill in the contact form
2. Attach a 1 KB .pdf or .jpg file
3. Click Send

**Expected:** The file is accepted (US6100 ACC2).

**Actual:** "The file extension is incorrect, we only accept txt files." The page itself says txt, pdf and jpg are allowed.

**Note:** The message text is stored before the file is refused, so trying again creates a duplicate message.

![Screenshot for BUG-17](../evidence/TC-UPL-02.jpg)

<a id="bug-18"></a>

## BUG-18: Eco-friendly filter and CO₂ sorting are reversed

**Severity:** Medium | **Priority:** P2 | **Area:** Catalogue | **Found by:** TC-CAT-05, TC-CAT-10

**Steps**

1. Choose CO₂ Rating (Best First)
2. Then reset and tick Show only eco-friendly products

**Expected:** Rating A and B products come first, and only they pass the eco filter.

**Actual:** Best First starts with rating E. The eco filter lists products rated D.

![Screenshot for BUG-18](../evidence/TC-CAT-10.jpg)

<a id="bug-19"></a>

## BUG-19: File size limits are not enforced

**Severity:** Medium | **Priority:** P2 | **Area:** File upload | **Found by:** TC-UPL-05, TC-UPL-07

**Steps**

1. Fill in the contact form
2. Attach a 0 KB .txt file, then repeat with one of 500 KB + 1 byte

**Expected:** Both are refused with a message (US6100 ACC4 and ACC5).

**Actual:** Both are uploaded and the thank-you message appears.

![Screenshot for BUG-19](../evidence/TC-UPL-07.jpg)

<a id="bug-20"></a>

## BUG-20: The contact form accepts an invalid e-mail

**Severity:** Medium | **Priority:** P2 | **Area:** Contact | **Found by:** TC-CON-03, API-12

**Steps**

1. Fill in the contact form with the e-mail user@@example
2. Click Send

**Expected:** A format error (US3424 ACC4).

**Actual:** The message is sent. The API accepts "not-an-email" as well.

![Screenshot for BUG-20](../evidence/TC-CON-03.jpg)

<a id="bug-21"></a>

## BUG-21: Search misses products where the term is part of a word

**Severity:** Medium | **Priority:** P2 | **Area:** Search | **Found by:** TC-SRC-01

**Steps**

1. Search for hammer

**Expected:** All 7 products with hammer in the name.

**Actual:** 6 products. Sledgehammer is missing.

![Screenshot for BUG-21](../evidence/TC-SRC-01.jpg)

<a id="bug-22"></a>

## BUG-22: Line totals in the cart always show $00.00

**Severity:** Medium | **Priority:** P2 | **Area:** Cart | **Found by:** TC-CRT-07

**Steps**

1. Add 2 x Combination Pliers and 1 x Slip Joint Pliers
2. Open the cart

**Expected:** Line totals of $28.30 and $9.17.

**Actual:** Both lines show $00.00. The cart total of $37.47 is correct.

![Screenshot for BUG-22](../evidence/TC-CRT-07.jpg)

<a id="bug-23"></a>

## BUG-23: More items than the stock can be added

**Severity:** Medium | **Priority:** P2 | **Area:** Cart | **Found by:** TC-CRT-05

**Steps**

1. Open Combination Pliers (11 in stock)
2. Set the quantity to 12 and click Add to cart

**Expected:** The quantity is refused or limited to 11.

**Actual:** All 12 items are in the cart. The only message is the general error of BUG-32, which says nothing about the stock.

![Screenshot for BUG-23](../evidence/TC-CRT-05.jpg)

<a id="bug-24"></a>

## BUG-24: A 9-character password is accepted although the form asks for 10

**Severity:** Medium | **Priority:** P3 | **Area:** Registration | **Found by:** TC-REG-07

**Steps**

1. Register with a 9-character password

**Expected:** "Password must be minimal 10 characters long."

**Actual:** The account is created.

![Screenshot for BUG-24](../evidence/TC-REG-07.jpg)

<a id="bug-25"></a>

## BUG-25: Names with a hyphen or an apostrophe are refused

**Severity:** Medium | **Priority:** P2 | **Area:** Registration | **Found by:** TC-REG-13

**Steps**

1. Register as Anne-Marie O'Brien

**Expected:** The account is created.

**Actual:** "Invalid character."

![Screenshot for BUG-25](../evidence/TC-REG-13.jpg)

<a id="bug-26"></a>

## BUG-26: The menu shows "User Data not found" instead of the customer name

**Severity:** Medium | **Priority:** P2 | **Area:** Login | **Found by:** TC-LOG-01

**Steps**

1. Sign in as a customer
2. Look at the menu

**Expected:** The name of the customer.

**Actual:** "User Data not found".

![Screenshot for BUG-26](../evidence/TC-LOG-01.jpg)

<a id="bug-27"></a>

## BUG-27: The profile swaps first and last name and does not show the city

**Severity:** Medium | **Priority:** P2 | **Area:** Profile | **Found by:** TC-PRO-01

**Steps**

1. Sign in as Quinn Tester from Lahore
2. Open Profile

**Expected:** First name Quinn, last name Tester, city Lahore.

**Actual:** First name Tester, last name Quinn, city "City not found".

![Screenshot for BUG-27](../evidence/TC-PRO-01.jpg)

<a id="bug-28"></a>

## BUG-28: Checkout does not prefill the saved postcode

**Severity:** Medium | **Priority:** P3 | **Area:** Checkout | **Found by:** TC-CHK-04

**Steps**

1. Sign in as a customer with postcode 54000
2. Go to the address step

**Expected:** Postcode 54000.

**Actual:** The field contains the text "missing value".

![Screenshot for BUG-28](../evidence/TC-CHK-04.jpg)

<a id="bug-29"></a>

## BUG-29: The payment list offers "Errror 304 - Missing Payment Gateway"

**Severity:** Medium | **Priority:** P3 | **Area:** Checkout | **Found by:** TC-CHK-08

**Steps**

1. Go to the payment step
2. Open the method list

**Expected:** Only real payment methods.

**Actual:** An error text is offered as a method.

![Screenshot for BUG-29](../evidence/TC-CHK-08.jpg)

<a id="bug-30"></a>

## BUG-30: Country and State labels are swapped on the registration page

**Severity:** Medium | **Priority:** P3 | **Area:** Registration | **Found by:** Exploratory session

**Steps**

1. Open the registration page
2. Compare the labels with the fields below them

**Expected:** The country list is labelled Country and the text field State.

**Actual:** The country list is labelled State and the state field Country.

![Screenshot for BUG-30](../evidence/TC-REG-06.jpg)

<a id="bug-31"></a>

## BUG-31: The subject list does not match the specification and contains error texts

**Severity:** Low | **Priority:** P3 | **Area:** Contact | **Found by:** TC-CON-04

**Steps**

1. Open Contact
2. Open the subject list

**Expected:** Customer Service, Webmaster, General and Info (US3424 ACC5).

**Actual:** General and Info are missing, and "Error 101: Subject not found" and "Error 202: Translation error" are offered.

![Screenshot for BUG-31](../evidence/TC-CON-04.jpg)

<a id="bug-32"></a>

## BUG-32: Adding to the cart or to favourites shows an error although it works

**Severity:** Medium | **Priority:** P2 | **Area:** Cart | **Found by:** TC-CRT-11, TC-FAV-01

**Steps**

1. Open Combination Pliers and click Add to cart
2. Read the message at the top right, then open the cart
3. Sign in and repeat with Add to favourites

**Expected:** A message confirms that the product was added.

**Actual:** "Oeps, something went wrong." appears, but the product is in the cart or in the favourites.

**Note:** Found during the manual check on the public copy, then confirmed on the local build.

![Screenshot for BUG-32](../evidence/TC-CRT-11.jpg)

<a id="bug-33"></a>

## BUG-33: The empty login form is sent to the server

**Severity:** Low | **Priority:** P4 | **Area:** Login | **Found by:** TC-LOG-03

**Steps**

1. Open Sign in
2. Click Login without typing

**Expected:** Required messages and no request.

**Actual:** A request is sent and "Invalid email or password" appears.

![Screenshot for BUG-33](../evidence/TC-LOG-03.jpg)

<a id="bug-34"></a>

## BUG-34: The file dialog is not limited to the allowed types

**Severity:** Low | **Priority:** P4 | **Area:** File upload | **Found by:** TC-UPL-08

**Steps**

1. Open Contact
2. Click the attachment field

**Expected:** Only txt, pdf and jpg files can be picked (US6100 ACC3).

**Actual:** The field has no accept attribute, so any file can be picked.

![Screenshot for BUG-34](../evidence/TC-UPL-08.jpg)

<a id="bug-35"></a>

## BUG-35: Spelling mistakes on the home page

**Severity:** Low | **Priority:** P4 | **Area:** UI text | **Found by:** TC-UI-01

**Steps**

1. Open the home page
2. Read the menu and the filter panel

**Expected:** Contact, Sort and Search.

**Actual:** Contakt, Sorth and Serch.

![Screenshot for BUG-35](../evidence/TC-UI-01.jpg)

<a id="bug-36"></a>

## BUG-36: Logo and search icon are broken images

**Severity:** Low | **Priority:** P4 | **Area:** UI text | **Found by:** TC-UI-02

**Steps**

1. Open the home page
2. Look at the logo and the Search heading

**Expected:** Both images load.

**Actual:** Both point to broken.png, which does not exist.

![Screenshot for BUG-36](../evidence/TC-UI-02.jpg)
