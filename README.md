# 🎓 Chatbot FAQ Acadêmico com Integração n8n

## 1. Visão Geral do Projeto

### 1.1 Título do Projeto Original

**Solução de Automação para Atendimento de Alunos via WhatsApp (Baseado em FAQ)**

### 1.2 Título do Projeto (PI I – MVP)

**Chatbot FAQ Acadêmico com Integração n8n**


## 2. Objetivo do Projeto

### 2.1 Objetivo Geral

Desenvolver um **protótipo funcional (MVP)** de chatbot acadêmico capaz de responder automaticamente perguntas frequentes de alunos, utilizando automação de fluxos com n8n e um banco de dados relacional.


## 3. Escopo do Projeto (PI I – MVP)

### 3.1 Funcionalidades Incluídas

* Recebimento de mensagens do usuário via interface web.
* Processamento da mensagem pelo n8n.
* Consulta ao banco PostgreSQL para buscar respostas.
* Retorno automático da resposta mais adequada.
* Exibição de menu de categorias.
* Registro das interações realizadas.


## 4. Tecnologias Utilizadas

| Camada         | Tecnologia              |
| -------------- | ----------------------- |
| Automação      | n8n                     |
| Banco de Dados | PostgreSQL              |
| Backend        | n8n (Workflows + SQL)   |
| Frontend       | React + Tailwind CSS    |
| Infraestrutura | Docker e Docker Compose |

---

## 5. Requisitos do Sistema

### 5.1 Requisitos Funcionais (RF)

* **RF01** – O sistema deve receber mensagens de usuários.
* **RF02** – O sistema deve identificar solicitações de menu ou categorias.
* **RF03** – O sistema deve consultar o banco de dados para buscar respostas.
* **RF04** – O sistema deve retornar respostas automáticas ao usuário.
* **RF05** – O sistema deve registrar todas as interações realizadas.

### 5.2 Requisitos Não Funcionais (RNF)

* **RNF01** – O sistema deve utilizar PostgreSQL como banco de dados relacional.
* **RNF02** – O sistema deve utilizar n8n para orquestração dos fluxos.
* **RNF03** – O sistema deve responder às requisições em tempo aceitável.
* **RNF04** – A interface deve ser simples e intuitiva.

---

## 6. Modelagem do Banco de Dados

### 6.1 Entidades Principais

* **Categoria**: Agrupa perguntas por tema.
* **Pergunta**: Contém o texto da pergunta e palavras-chave.
* **Resposta**: Texto da resposta associada a uma pergunta.
* **Interação**: Registro das mensagens trocadas.

### 6.2 Diagrama Entidade-Relacionamento (DER)

![Diagrama ER](faq_chatbot%20-%20public.png)


## 7. Diagramas UML

### 7.1 Diagrama de Casos de Uso

![Diagrama de Casos de Uso](usdiagram.png)

### 7.2 Diagrama de Classes

![Diagrama de classes](mermaid-diagram-2026-02-05-182813.png)




## 9. Fluxo de Conversação no n8n

1. Receber mensagem via Webhook.
2. Normalizar e validar o texto.
3. Verificar se é solicitação de menu.
4. Consultar o PostgreSQL.
5. Montar a resposta.
6. Registrar a interação.
7. Retornar a resposta ao usuário.

---



## 10. Como Executar o Projeto


### 10.1 Pré-requisitos

* Docker
* Docker Compose
* Node.js (para frontend)

### 10.2 Subindo o Ambiente

```bash
docker compose up -d
```

Após a execução:

O n8n estará disponível em:
http://localhost:5678

O PostgreSQL será iniciado automaticamente pelo Docker Compose.

### 10.2 Criação e Preparação do Banco de Dados

* Crie o banco de dados no PostgreSQL:

```sql
CREATE DATABASE faq_chatbot;
```

---

* Execute o script SQL localizado na pasta database/, responsável pela criação das tabelas, funções e dados iniciais(Esse script deve ser executado dentro do container ou via ferramenta de gerenciamento (psql, DBeaver, etc.).)

### 10.3 Importação do Workflow no n8n

* Acesse o painel do n8n (http://localhost:5678).

* Clique em Import Workflow.

* Selecione o arquivo:

```bash
chatbot_faq_workflow.json
```

* Configure a credencial de conexão com o PostgreSQL.

* Ative o workflow importado.

### 10.4 Executando o Frontend

```bash
cd chatbot
npm install
npm start
```

---

## 11. Conhecimentos Aplicados

* **Engenharia de Software**: levantamento de requisitos, modelagem de dados, UML.
* **Automação**: criação de workflows no n8n.
* **Banco de Dados**: modelagem relacional e consultas SQL em PostgreSQL.
* **Desenvolvimento Web**: integração frontend-backend.

---

