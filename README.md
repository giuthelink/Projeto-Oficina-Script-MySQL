
# Script MySQL Projeto Oficina

Neste desafio, foi-me proposta a criação de um Esquema Lógico e Físico em MySQL a respeito de uma Oficina que realiza reparos e manutenções nos veículos de seus clientes. O esquema foi construído baseado no modelo conceitual proposto em um desafio anterior.

Além das Queries simples, realizei também consultas mais complexas utilizando filtragem com 'WHERE', condicionamento com 'HAVING', ordenação com 'ORDER BY' e uní tabelas utilizando 'JOIN', tudo conforme solicitado, eis abaixo alguns exemplos:

 Ex: Todas as peças cadastradas e seus respectivos valores

    SELECT descricao, valor FROM Peca;
    
Ex: Mecânicos especializados em Motor

    SELECT nome, endereco FROM Mecanico WHERE especialidade = 'Motor';

Ex: Número de Veículos que cada cliente possui

    SELECT c.nome, COUNT(v.idVeiculo) AS quantidade_veiculos FROM Cliente c
    LEFT JOIN Veiculo v ON c.idCliente = v.FK_idCliente GROUP BY c.idCliente;

Ex: Diferença entre o dia de início e o dia de conclusão de cada Ordem de Servico

    SELECT idOrdem_de_Servico, DATEDIFF(data_conclusao, Data_de_emissao) AS dias_execucao FROM Ordem_de_Servico;


 Ex: Mecânicos Ordenados por Especialidade

    SELECT nome, especialidade FROM Mecanico ORDER BY especialidade ASC;

Ex: Serviços com valor de mão de obra acima de 100 reais em média

    SELECT Descricao, AVG(valorMaodeObra) AS media_valor FROM Servico GROUP BY idServico HAVING AVG(valorMaodeObra) > 100;

Ex: Ordens de Servico e Peças utilizadas

    SELECT os.idOrdem_de_Servico, p.descricao FROM Ordem_de_Servico os 
    LEFT JOIN Ordem_de_Servico_has_Peca osp ON os.idOrdem_de_Servico = osp.FK_idOrdem_de_Servico
    LEFT JOIN Peca p ON osp.FK_idPeca = p.idPeca;

### Extra: 
Além do que foi solicitado, criei Triggers para realizar Backup dos Dados das tabelas 'Ordem_de_servico' e 'Cliente', salvando os Dados da tabela antiga sempre que há uma atualização na tabela.

Somando-se a isso, criei também algumas Views para automatizar consultas mais complexas no dia a dia.

### Conecte-se comigo 🤝🌐

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/giuliano-ferreira-563823210/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/giuthelink)
[![E-mail](https://img.shields.io/badge/-Email-000?style=for-the-badge&logo=microsoft-outlook&logoColor=007BFF)](mailto:giuliano.br.work@outlook.com)

# MySQL Script – Auto Shop Project

In this challenge, I was tasked with creating a Logical and Physical Schema in MySQL for a Auto Shop that performs repairs and maintenance on its customers’ vehicles. The schema was built based on the conceptual model proposed in a previous challenge.

In addition to simple queries, I also created more complex queries using filtering with WHERE, conditioning with HAVING, sorting with ORDER BY, and joining tables using JOIN, all as requested. Here are some examples:

Ex: All registered parts and their respective values

    SELECT descricao, valor FROM Peca;


Ex: Mechanics specialized in Engine

    SELECT nome, endereco FROM Mecanico WHERE especialidade = 'Motor';


Ex: Number of Vehicles each customer owns

    SELECT c.nome, COUNT(v.idVeiculo) AS quantidade_veiculos  FROM Cliente c
    LEFT JOIN Veiculo v ON c.idCliente = v.FK_idCliente GROUP BY c.idCliente;


Ex: Difference between the start date and completion date of each Service Order

    SELECT idOrdem_de_Servico, DATEDIFF(data_conclusao, Data_de_emissao) AS dias_execucao  FROM Ordem_de_Servico;


Ex: Mechanics Ordered by Specialty

    SELECT nome, especialidade FROM Mecanico ORDER BY especialidade ASC;


Ex: Services with average labor cost above 100 reais

    SELECT Descricao, AVG(valorMaodeObra) AS media_valor FROM Servico 
    GROUP BY idServico HAVING AVG(valorMaodeObra) > 100;


Ex: Service Orders and Parts used

    SELECT os.idOrdem_de_Servico, p.descricao FROM Ordem_de_Servico os 
    LEFT JOIN Ordem_de_Servico_has_Peca osp ON os.idOrdem_de_Servico   osp.FK_idOrdem_de_Servico
    LEFT JOIN Peca p ON osp.FK_idPeca = p.idPeca;

### Extra:

In addition to what was requested, I created Triggers to perform data backup of the Ordem_de_servico and Cliente tables, saving the old table data whenever there is an update.

Furthermore, I also created some Views to automate more complex queries for daily use.

### Connect with me 🤝🌐
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/giuliano-ferreira-563823210/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/giuthelink)
[![E-mail](https://img.shields.io/badge/-Email-000?style=for-the-badge&logo=microsoft-outlook&logoColor=007BFF)](mailto:giuliano.br.work@outlook.com)