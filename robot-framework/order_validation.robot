*** Settings ***
Documentation    Fictional order calculation checks for Robot Framework practice.

*** Test Cases ***
Single Item Order
    ${total}=    Calculate Order Total    1    1200
    Should Be Equal As Integers    ${total}    1200

Multiple Item Order
    ${total}=    Calculate Order Total    3    1200
    Should Be Equal As Integers    ${total}    3600

Free Item Order
    ${total}=    Calculate Order Total    2    0
    Should Be Equal As Integers    ${total}    0

Reject Zero Quantity
    Run Keyword And Expect Error    Quantity must be positive    Calculate Order Total    0    1200

Reject Negative Price
    Run Keyword And Expect Error    Price must be non-negative    Calculate Order Total    1    -100

*** Keywords ***
Calculate Order Total
    [Arguments]    ${quantity}    ${unit_price}
    ${quantity}=    Convert To Integer    ${quantity}
    ${unit_price}=    Convert To Integer    ${unit_price}
    IF    $quantity <= 0
        Fail    Quantity must be positive
    END
    IF    $unit_price < 0
        Fail    Price must be non-negative
    END
    ${total}=    Evaluate    $quantity * $unit_price
    RETURN    ${total}
