*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem

*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com
# Path to local chromedriver (place chromedriver.exe in tests\libs)
# resource is in tests/resources, so go up one level to reach tests/libs
${CHROMEDRIVER}    ${CURDIR}${/}..${/}libs${/}chromedriver.exe

*** Keywords ***
Prepare Browser
    Ensure ChromeDriver Exists
    Open Browser    ${BASE_URL}    Chrome    executable_path=${CHROMEDRIVER}
    Maximize Browser Window

Ensure ChromeDriver Exists
    [Documentation]    Fail early if local chromedriver is missing.
    File Should Exist    ${CHROMEDRIVER}

Close Browser
    Close All Browsers
