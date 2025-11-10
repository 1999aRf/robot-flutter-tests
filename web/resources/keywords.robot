*** Keywords ***
Open App
    [Arguments]    ${url}
    New Browser    chromium    headless=False
    New Page       ${url}
    Sleep    15s
    # Wait For Elements State    css=input[new-todo], timeout=10s

Add Todo
    [Arguments]    ${text}
    Fill Text    css=input.new-todo    ${text}
    Press Key    css=input.new-todo    Enter
    Wait For Elements State    xpath=//label[text()="${text}"]    visible    timeout=5s

Page Should Contain Add Todo Button
    Wait For Elements State    xpath=//flt-semantics[@role="button" and text()="Add Todo"]    visible    timeout=5s

Page Should Contain Tabs
    Wait For Elements State    xpath=//flt-semantics[@role="button" and contains(text(), "Todos") and contains(text(), "Tab 1 of 2")]    visible    timeout=10s
    Wait For Elements State    xpath=//flt-semantics[@role="button" and contains(text(), "Stats") and contains(text(), "Tab 2 of 2")]    visible    timeout=10s

Click Add Todo Button
    Click    xpath=//flt-semantics[@role="button" and text()="Add Todo"]

Should See Todo
    [Arguments]    ${text}
    ${elements}=    Get Elements    xpath=//label[text()="${text}"]
    Length Should Be    ${elements}    1

Close App
    Close Browser