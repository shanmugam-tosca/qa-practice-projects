# Order management — manual testing case study

## Scope and assumptions
This fictional practice application lets a customer place an order. Quantity must be a whole number from 1 to 10, stock must cover the quantity, and the order total equals quantity times unit price. No payment or personal data is used. These are sample requirements and can be adapted to a real story.

## Test cases

| ID | Scenario | Preconditions and steps | Expected result |
| --- | --- | --- | --- |
| OM-01 | Valid order | Stock 5, price 12.00. Enter quantity 3 and submit. | One order is created with quantity 3 and total 36.00. |
| OM-02 | Minimum quantity | Stock 5. Enter 1 and submit. | Order is accepted. |
| OM-03 | Maximum quantity | Stock 15. Enter 10 and submit. | Order is accepted. |
| OM-04 | Below minimum | Stock 5. Enter 0 and submit. | Validation appears and no order is created. |
| OM-05 | Above maximum | Stock 15. Enter 11 and submit. | Validation appears and no order is created. |
| OM-06 | Insufficient stock | Stock 2. Enter 3 and submit. | Stock warning appears and no order is created. |
| OM-07 | Non-integer quantity | Stock 5. Enter 1.5 and submit. | Whole-number validation appears and no order is created. |

## Exploratory testing
Charter — explore repeated submissions and correction of invalid quantities. Observe whether the interface prevents duplicate orders and preserves useful input. Record environment, steps and evidence for unexpected results.

## Illustrative defect
**Title:** Duplicate order created after repeated submit. **Related case:** OM-01. **Steps:** Enter a valid order, then submit twice quickly. **Expected:** One order. **Illustrative actual:** Two orders appear. **Suggested severity:** Major, subject to team triage. **Retest:** Repeat after the fix, verify one order and record the result before closure.

## Traceability
Map each case to the relevant story acceptance criterion in Jira. Record execution status and evidence during an actual run. All results above are expected or illustrative, and no live application has been tested.
