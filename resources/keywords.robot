*** Settings ***
Library    SeleniumLibrary

*** Keywords ***

Open Browser To Login Page
    [Documentation]    Launches browser and navigates to the application URL
    Open Browser        ${URL}         ${BROWSER}
    Maximize Browser Window

Login To Application
    [Documentation]    Inputs valid username and password and submits login form
    Input Text    id=username                    ${USERNAME}
    Input Text    id=password                    ${PASSWORD}
    Click Button  xpath=//button[@type='submit']
    Wait Until Page Contains Element    id=logout

Verify Login Successful
    [Documentation]    Verifies successful login by checking logout button visibility
    Element Should Be Visible    id=logout

Logout From Application
    [Documentation]    Logs out from the application and closes browser
    Click Button    id=logout
    Close Browser