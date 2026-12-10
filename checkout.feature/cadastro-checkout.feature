# language: pt

Funcionalidade: Cadastro no checkout
  Como cliente da EBAC-SHOP
  Quero concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que estou na tela de checkout
    E visualizo o formulário com os campos obrigatórios marcados com asteriscos

  Cenário: Concluir cadastro no checkout com dados obrigatórios válidos
    Quando preencho todos os campos obrigatórios marcados com asteriscos com dados válidos
    E finalizo o cadastro no checkout
    Então meu cadastro deve ser concluído com sucesso para finalizar a compra

  Esquema do Cenário: Validar campos obrigatórios e formato do e-mail
    Quando tento concluir o cadastro com o e-mail "<email>"
    E os campos obrigatórios estão na seguinte situação: "<situacao_campos>"
    E clico em "Concluir cadastro"
    Então o sistema deve impedir a conclusão do cadastro
    E exibir a mensagem "<mensagem>"

    Exemplos:
      | email               | situacao_campos              | mensagem                                     |
      | cliente@exemplo.com | um campo em branco           | Favor preencher todos os campos obrigatórios |
      | cliente@exl.com     | mais de um campo em branco   | Favor preencher todos os campos obrigatórios |
      | cliente@email.com   | todos em branco              | Favor preencher todos os campos obrigatórios |
      | cliente             | todos preenchidos            | E-mail com formato inválido                  |
      | cliente@            | todos preenchidos            | E-mail com formato inválido                  |
      | @exemplo.com.br     | todos preenchidos            | E-mail com formato inválido                  |
