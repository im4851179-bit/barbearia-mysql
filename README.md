# Barbearia MySQL

Modelagem e consultas SQL de um banco de dados para uma barbearia. O projeto parte de um Modelo Entidade-Relacionamento (MER), passa pela criação das tabelas em MySQL e termina com consultas que respondem perguntas de negócio.

## O que o banco resolve

Uma barbearia precisa saber quais serviços dão mais retorno, em quais horários tem mais movimento e quais clientes deixaram de voltar. Este banco guarda clientes, barbeiros, serviços, agendamentos e pagamentos, com regras que impedem dados inconsistentes, como um pagamento sem agendamento ou dois pagamentos para o mesmo atendimento.

## Modelo

O MER tem seis entidades:

- **Cliente**: quem agenda os atendimentos.
- **Barbeiro**: quem realiza os atendimentos.
- **Servico**: o catálogo, com preço e duração.
- **Agendamento**: liga cliente e barbeiro em uma data e hora, com status (agendado, concluído ou cancelado).
- **Item_Agendamento**: resolve a relação de muitos para muitos entre agendamento e serviço, porque um atendimento pode ter mais de um serviço.
- **Pagamento**: uma linha por agendamento, com valor e forma de pagamento.

![MER da barbearia](mer_barbearia.png)

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `barbearia.sql` | Cria o banco, as tabelas com chaves primárias e estrangeiras, e insere dados de teste. |
| `barbearia_consultas.sql` | Consultas de negócio, uma por pergunta. |
| `mer_barbearia.png` | Diagrama do modelo entidade-relacionamento. |

## Como executar

1. Abra o MySQL Workbench (ou outro cliente MySQL) e conecte ao servidor.
2. Execute o arquivo `barbearia.sql` inteiro. Ele apaga o banco `barbearia` se ele já existir e cria tudo do zero.
3. Confira a carga com `SHOW TABLES;`. Devem aparecer seis tabelas.
4. Execute `barbearia_consultas.sql`, uma consulta por vez.

Atenção: o script `barbearia.sql` apaga o banco antes de criá-lo. Não use em um banco com dados que você queira manter.

## Perguntas respondidas

**1. Qual serviço fatura mais?**
Soma o valor cobrado por serviço em atendimentos concluídos. Com os dados de teste, o serviço "Corte + barba" lidera, com R$ 165,00 em 3 atendimentos.

**2. Qual o horário de pico?**
Conta os agendamentos por hora, ignorando os cancelados. Com os dados de teste, o pico está às 9h e às 10h.

**3. Quais clientes não voltam há 60 dias?**
Mostra os clientes cuja última visita concluída é mais antiga que 60 dias, incluindo quem nunca concluiu um atendimento. Com os dados de teste, a consulta retorna vazia, porque todas as visitas são recentes. Para ver resultados, troque `60` por `30`.

## Próximos passos

- Trigger para impedir dois agendamentos do mesmo barbeiro no mesmo horário, considerando a duração do serviço.
- Painel no Power BI conectado a este banco, com faturamento, horários e clientes inativos.

## Tecnologias

- MySQL 8
- MySQL Workbench
- draw.io (diagrama do MER)

## Autor

Feito por **Iago Matheus**. Estudante de Full Stack, com foco em dados.
[LinkedIn](https://www.linkedin.com/in/iago-matheus-85735936b)

## Licença

Este projeto usa a licença MIT. Veja o arquivo `LICENSE`.
