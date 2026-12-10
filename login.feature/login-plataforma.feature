# language: pt

Funcionalidade: Login na plataforma
  Como cliente da EBAC-SHOP
  Quero me autenticar na plataforma
  Para visualizar meus pedidos

  Contexto:
    Dado que estou na tela de login

  Cenário: Acessar o checkout com credenciais válidas
    Dado que possuo uma conta cadastrada com credenciais válidas
    Quando preencho o usuário e a senha válidos
    E clico em "Entrar"
    Então devo ser direcionado para a tela de checkout

  Esquema do Cenário: Exibir alerta quando uma credencial é inválida
    Quando preencho o usuário "<usuario>" e a senha "<senha>"
    E clico em "Entrar"
    Então o sistema deve impedir o acesso e exibir o alerta "Usuário ou senha inválidos"

    Exemplos:
      | usuario                | senha       |
      | xyz@ebacexemplo.com.br | SenhaValida |
      | cliente@exemplo.com    | SenhaErrada |
