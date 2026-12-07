# language: pt

Funcionalidade: Login na plataforma
  Como cliente da EBAC-SHOP
  Quero me autenticar na plataforma
  Para visualizar meus pedidos

  Contexto:
    Dado que existe uma conta de cliente cadastrada com credenciais válidas

  Cenário: Acessar o checkout com credenciais válidas
    Quando me autentico com as credenciais válidas da conta
    Então devo ser direcionado para a tela de checkout

  Esquema do Cenário: Exibir alerta quando uma credencial é inválida
    Quando informo um valor inválido no campo <campo> e mantenho os demais dados válidos
    Então devo ver o alerta "Usuário ou senha inválidos"

    Exemplos:
      | campo   |
      | usuário |
      | senha   |
