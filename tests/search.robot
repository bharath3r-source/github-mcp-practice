*** Settings ***
Resource    resources/common.resource
Suite Setup    Prepare Browser
Suite Teardown    Close Browser

*** Test Cases ***
Open Rahul Shetty Academy Homepage
    [Documentation]    Open the homepage and verify the title contains "Rahul"
    ${title}=    Get Title
    Should Contain    ${title}    Rahul
