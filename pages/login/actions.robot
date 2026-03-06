*** Settings ***
Library    SeleniumLibrary
Resource   locators.robot

*** Keywords ***
Realizar login mihmo
    [Arguments]    ${email}    ${senha}

    Wait Until Page Contains Element    ${EMAIL_INPUT}    30s

    Execute Javascript    var u=document.querySelector('input[name="username"]');u.value='${email}';u.dispatchEvent(new Event('input',{bubbles:true}));
    Execute Javascript    var p=document.querySelector('input[name="password"]');p.value='${senha}';p.dispatchEvent(new Event('input',{bubbles:true}));

    Click Element    ${LOGIN_BUTTON}