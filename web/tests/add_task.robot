*** Settings ***
Library    Browser
Resource   ../resources/keywords.robot

*** Variables ***
${URL}    http://localhost:60197/   # если flutter run открыл другой порт — подставь его

*** Test Cases ***
Web: Add Todo Item
    Open App    ${URL}
    Page Should Contain Add Todo Button
    Page Should Contain Tabs
    Click Add Todo Button
    Close App
