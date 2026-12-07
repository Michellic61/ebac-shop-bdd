# language: pt

Funcionalidade: Cadastro no checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que iniciei o checkout de uma compra

  Cenário: Concluir cadastro com os dados obrigatórios válidos
    Quando preencho todos os campos obrigatórios marcados com asterisco com dados válidos
    E confirmo o cadastro
    Então meu cadastro deve ser concluído

  Esquema do Cenário: Recusar e-mail em formato inválido
    Dado que os demais campos obrigatórios estão preenchidos corretamente
    Quando tento concluir o cadastro com o e-mail <email>
    Então devo receber uma mensagem de erro para o e-mail
    E meu cadastro não deve ser concluído

    Exemplos:
      | email       |
      | usuario.com |
      | usuario@    |

  Cenário: Alertar quando um campo obrigatório está vazio
    Dado que um ou mais campos obrigatórios marcados com asterisco estão vazios
    Quando tento concluir o cadastro
    Então devo receber uma mensagem de alerta
    E meu cadastro não deve ser concluído
