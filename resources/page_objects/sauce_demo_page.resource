*** Settings ***
Resource    ../keywords/browser_keywords.resource

*** Variables ***
${SAUCE_LOGIN_PAGE_TITLE}                    Swag Labs
${SAUCE_USERNAME_FIELD}                     id:user-name
${SAUCE_PASSWORD_FIELD}                     id:password
${SAUCE_LOGIN_BUTTON}                       id:login-button
${SAUCE_INVENTORY_CONTAINER}                id:inventory_container
${SAUCE_SORT_DROPDOWN}                      css:.product_sort_container
${SAUCE_CART_LINK}                          css:.shopping_cart_link
${SAUCE_CART_BADGE}                         css:.shopping_cart_badge
${SAUCE_CART_ITEM_NAME}                     css:.cart_item .inventory_item_name
${SAUCE_OVERVIEW_ITEM_NAME}                 css:.inventory_item_name
${SAUCE_CHECKOUT_BUTTON}                    id:checkout
${SAUCE_FIRST_NAME_FIELD}                   id:first-name
${SAUCE_LAST_NAME_FIELD}                    id:last-name
${SAUCE_POSTAL_CODE_FIELD}                  id:postal-code
${SAUCE_CONTINUE_BUTTON}                    id:continue
${SAUCE_OVERVIEW_TITLE}                     css:.title
${SAUCE_SUMMARY_INFO}                       css:.summary_info
${SAUCE_PAYMENT_INFORMATION}                xpath:(//div[contains(@class, "summary_info_label")])[1]
${SAUCE_PAYMENT_VALUE}                      xpath:(//div[contains(@class, "summary_value_label")])[1]
${SAUCE_SHIPPING_INFORMATION}               xpath:(//div[contains(@class, "summary_info_label")])[2]
${SAUCE_SHIPPING_VALUE}                     xpath:(//div[contains(@class, "summary_value_label")])[2]
${SAUCE_ITEM_TOTAL}                         css:.summary_subtotal_label
${SAUCE_TAX}                                css:.summary_tax_label
${SAUCE_TOTAL}                              css:.summary_total_label
${SAUCE_FINISH_BUTTON}                      id:finish
${SAUCE_COMPLETE_HEADER}                    css:.complete-header
${SAUCE_COMPLETE_TEXT}                      css:.complete-text
${SAUCE_BACK_HOME_BUTTON}                   id:back-to-products

*** Keywords ***
Open Sauce Demo Login Page
    Open Browser For Test    ${BASE_URL}
    Wait Until Element Is Visible    ${SAUCE_USERNAME_FIELD}
    Element Should Be Visible    ${SAUCE_USERNAME_FIELD}
    Element Should Be Enabled    ${SAUCE_USERNAME_FIELD}
    Element Should Be Visible    ${SAUCE_PASSWORD_FIELD}
    Element Should Be Enabled    ${SAUCE_PASSWORD_FIELD}
    Element Should Be Visible    ${SAUCE_LOGIN_BUTTON}
    Element Should Be Enabled    ${SAUCE_LOGIN_BUTTON}

Login To Sauce Demo
    [Arguments]    ${username}=${SAUCE_USERNAME}    ${password}=${SAUCE_PASSWORD}
    Input Text    ${SAUCE_USERNAME_FIELD}    ${username}
    Input Text    ${SAUCE_PASSWORD_FIELD}    ${password}
    Click Button    ${SAUCE_LOGIN_BUTTON}
    Wait Until Element Is Visible    ${SAUCE_INVENTORY_CONTAINER}
    Element Should Be Visible    ${SAUCE_INVENTORY_CONTAINER}

Verify Sauce Demo Inventory Page
    ${title}=    Get Title
    Should Contain    ${title}    ${SAUCE_LOGIN_PAGE_TITLE}
    Wait Until Element Is Visible    ${SAUCE_SORT_DROPDOWN}
    Element Should Be Visible    ${SAUCE_SORT_DROPDOWN}
    Element Should Be Enabled    ${SAUCE_SORT_DROPDOWN}
    Element Should Be Visible    ${SAUCE_CART_LINK}
    Element Should Be Enabled    ${SAUCE_CART_LINK}

Search For Sauce Demo Product
    [Arguments]    ${product_name}
    Select From List By Label    ${SAUCE_SORT_DROPDOWN}    Name (A to Z)
    ${product_name_locator}=    Set Variable
    ...    xpath://div[contains(@class, "inventory_item_name") and normalize-space(.)="${product_name}"]
    ${add_to_cart_locator}=    Set Variable
    ...    xpath://div[contains(@class, "inventory_item_name") and normalize-space(.)="${product_name}"]/ancestor::div[@class="inventory_item"]//button
    Wait Until Element Is Visible    ${product_name_locator}
    Element Should Be Visible    ${product_name_locator}
    ${actual_name}=    Get Text    ${product_name_locator}
    Should Be Equal As Strings    ${actual_name}    ${product_name}
    Element Should Be Visible    ${add_to_cart_locator}
    Element Should Be Enabled    ${add_to_cart_locator}
    RETURN    ${add_to_cart_locator}

Add Sauce Demo Product To Cart
    [Arguments]    ${product_name}
    ${add_to_cart_locator}=    Search For Sauce Demo Product    ${product_name}
    Execute Javascript    document.getElementById("add-to-cart-sauce-labs-backpack").click()
    ${remove_locator}=    Set Variable
    ...    xpath://div[contains(@class, "inventory_item_name") and normalize-space(.)="${product_name}"]/ancestor::div[@class="inventory_item"]//button
    Wait Until Element Contains    ${remove_locator}    Remove
    Element Should Contain    ${remove_locator}    Remove
    Element Should Be Visible    ${SAUCE_CART_BADGE}
    Element Text Should Be    ${SAUCE_CART_BADGE}    1

Open Sauce Demo Cart
    Execute Javascript    document.querySelector(".shopping_cart_link").click()
    Wait Until Element Is Visible    ${SAUCE_CART_ITEM_NAME}
    Element Should Be Visible    ${SAUCE_CART_ITEM_NAME}

Verify Sauce Demo Cart Item
    [Arguments]    ${product_name}
    ${cart_item_name}=    Get Text    ${SAUCE_CART_ITEM_NAME}
    Should Be Equal As Strings    ${cart_item_name}    ${product_name}
    Element Should Be Visible    ${SAUCE_CHECKOUT_BUTTON}
    Element Should Be Enabled    ${SAUCE_CHECKOUT_BUTTON}

Start Sauce Demo Checkout
    Execute Javascript    document.getElementById("checkout").click()
    Wait Until Element Is Visible    ${SAUCE_FIRST_NAME_FIELD}
    Element Should Be Visible    ${SAUCE_FIRST_NAME_FIELD}
    Element Should Be Enabled    ${SAUCE_FIRST_NAME_FIELD}
    Element Should Be Visible    ${SAUCE_LAST_NAME_FIELD}
    Element Should Be Enabled    ${SAUCE_LAST_NAME_FIELD}
    Element Should Be Visible    ${SAUCE_POSTAL_CODE_FIELD}
    Element Should Be Enabled    ${SAUCE_POSTAL_CODE_FIELD}
    Element Should Be Visible    ${SAUCE_CONTINUE_BUTTON}
    Element Should Be Enabled    ${SAUCE_CONTINUE_BUTTON}

Enter Sauce Demo Checkout Information
    [Arguments]    ${first_name}=Rajendar    ${last_name}=Bolla    ${postal_code}=500001
    Execute Javascript
    ...    const input = document.getElementById("first-name");
    ...    Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, "value").set.call(input, arguments[0]);
    ...    input.dispatchEvent(new Event("input", { bubbles: true }));
    ...    ARGUMENTS    ${first_name}
    Textfield Value Should Be    ${SAUCE_FIRST_NAME_FIELD}    ${first_name}
    Execute Javascript
    ...    const input = document.getElementById("last-name");
    ...    Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, "value").set.call(input, arguments[0]);
    ...    input.dispatchEvent(new Event("input", { bubbles: true }));
    ...    ARGUMENTS    ${last_name}
    Textfield Value Should Be    ${SAUCE_LAST_NAME_FIELD}    ${last_name}
    Execute Javascript
    ...    const input = document.getElementById("postal-code");
    ...    Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, "value").set.call(input, arguments[0]);
    ...    input.dispatchEvent(new Event("input", { bubbles: true }));
    ...    ARGUMENTS    ${postal_code}
    Textfield Value Should Be    ${SAUCE_POSTAL_CODE_FIELD}    ${postal_code}
    Execute Javascript    document.querySelector("form").requestSubmit()
    Wait Until Element Is Visible    ${SAUCE_OVERVIEW_TITLE}

Verify Sauce Demo Checkout Overview
    [Arguments]    ${product_name}
    ${overview_title}=    Get Text    ${SAUCE_OVERVIEW_TITLE}
    Should Be Equal As Strings    ${overview_title}    Checkout: Overview
    ${item_name}=    Get Text    ${SAUCE_OVERVIEW_ITEM_NAME}
    Should Be Equal As Strings    ${item_name}    ${product_name}
    Element Should Be Visible    ${SAUCE_FINISH_BUTTON}
    Element Should Be Enabled    ${SAUCE_FINISH_BUTTON}

Validate Sauce Demo Order Invoice
    Wait Until Element Is Visible    ${SAUCE_SUMMARY_INFO}
    Element Should Be Visible    ${SAUCE_SUMMARY_INFO}
    ${payment_label}=    Get Text    ${SAUCE_PAYMENT_INFORMATION}
    Should Be Equal As Strings    ${payment_label}    Payment Information:
    ${payment_value}=    Get Text    ${SAUCE_PAYMENT_VALUE}
    Should Be Equal As Strings    ${payment_value}    SauceCard #31337
    ${shipping_label}=    Get Text    ${SAUCE_SHIPPING_INFORMATION}
    Should Be Equal As Strings    ${shipping_label}    Shipping Information:
    ${shipping_value}=    Get Text    ${SAUCE_SHIPPING_VALUE}
    Should Contain    ${shipping_value}    Pony Express
    ${item_total}=    Get Text    ${SAUCE_ITEM_TOTAL}
    Should Be Equal As Strings    ${item_total}    Item total: $29.99
    ${tax}=    Get Text    ${SAUCE_TAX}
    Should Be Equal As Strings    ${tax}    Tax: $2.40
    ${total}=    Get Text    ${SAUCE_TOTAL}
    Should Be Equal As Strings    ${total}    Total: $32.39

Place Sauce Demo Order
    Execute Javascript    document.getElementById("finish").click()
    Wait Until Element Is Visible    ${SAUCE_COMPLETE_HEADER}
    Element Should Be Visible    ${SAUCE_COMPLETE_HEADER}
    ${complete_header}=    Get Text    ${SAUCE_COMPLETE_HEADER}
    Should Be Equal As Strings    ${complete_header}    Thank you for your order!
    ${complete_text}=    Get Text    ${SAUCE_COMPLETE_TEXT}
    Should Contain    ${complete_text}    dispatched
    Element Should Be Visible    ${SAUCE_BACK_HOME_BUTTON}
    Element Should Be Enabled    ${SAUCE_BACK_HOME_BUTTON}
