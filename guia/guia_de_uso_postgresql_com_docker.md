# 🐘 Guia Rápido: PostgreSQL com Docker no Terminal

Este guia documenta o fluxo de trabalho para iniciar, acessar e executar scripts SQL no ambiente de estudos de **Sistema de Banco de Dados** utilizando **PostgreSQL** rodando em um contêiner **Docker**.

---

## 📋 Configurações do Ambiente

* **Nome do contêiner:** `estudo-bd`
* **Usuário padrão:** `postgres`
* **Senha:** `senha_estudo`
* **Porta:** `5432`

---

## 1. Verificar o status do Docker e do contêiner

Antes de começar, verifique se o contêiner já está rodando ou se está parado:

```bash
# Lista apenas os contêineres ativos no momento
docker ps

# Lista todos os contêineres (ativos e parados)
docker ps -a
```

---

## 2. Iniciar e parar o banco de dados

Caso o contêiner `estudo-bd` apareça como parado (`Exited`), inicie-o com:

```bash
docker start estudo-bd
```

Quando terminar de estudar e quiser encerrar o contêiner para economizar recursos:

```bash
docker stop estudo-bd
```

---

## 3. Executar um arquivo `.sql` pelo terminal

Para rodar um script SQL (como criação de tabelas e inserção de dados) diretamente no banco de dados sem precisar abrir o terminal interativo:

```bash
docker exec -i estudo-bd psql -U postgres < nome_do_arquivo.sql
```

> **Dica:** Você pode criar ou editar seus arquivos diretamente pelo terminal usando o editor `nano`:
> ```bash
> nano nome_do_arquivo.sql
> ```
> *(Para salvar: `Ctrl + O` e `Enter` | Para sair: `Ctrl + X`)*

---

## 4. Acessar o terminal interativo do PostgreSQL (`psql`)

Para digitar consultas (`SELECT`, `INSERT`, etc.) manualmente e visualizar os resultados em tempo real:

```bash
docker exec -it estudo-bd psql -U postgres
```

Quando a conexão funcionar, o prompt do terminal mudará para `postgres=#`.

### Comandos úteis dentro do `psql`

| Comando | O que faz |
| :--- | :--- |
| `\dt` | Lista todas as tabelas do banco de dados atual |
| `\d nome_da_tabela` | Mostra a estrutura (colunas, tipos e chaves) de uma tabela |
| `\l` | Lista todos os bancos de dados existentes |
| `\c nome_do_banco` | Conecta a outro banco de dados específico |
| `\q` | Sai do terminal do PostgreSQL e volta para o terminal do Ubuntu |

*(Lembre-se de sempre finalizar os comandos SQL com ponto e vírgula `;` antes de apertar Enter).*

---

## 🛠️ Solução de Problemas Comuns

### Erro: `permission denied` ao rodar comandos do Docker
Se abrir uma nova aba do terminal e o Docker pedir permissão de administrador (`sudo`), atualize as permissões do grupo na sessão atual:
```bash
newgrp docker
```

### Precisa recriar o contêiner do zero?
Se algum dia excluir o contêiner ou precisar criar um ambiente completamente limpo:
```bash
# (Opcional) Remove um contêiner antigo com o mesmo nome
docker rm -f estudo-bd

# Cria e inicia um novo contêiner PostgreSQL
docker run --name estudo-bd -e POSTGRES_PASSWORD=senha_estudo -p 5432:5432 -d postgres
```
