*** Settings ***
Resource    ../Resource/PO/LandingPage.robot
Resource    ../Resource/PO/TopNav.robot

*** Keywords ***
Confirmar Que Pagina Inicial Estar no Ar
    Acessar Ao E-commerce    ${URL}
    Validar Pagina Inicial Do E-commerce


Utilizar a Barra de Busca
    Buscar Produtos