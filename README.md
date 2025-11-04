# Projeto: Banco de Dados II — Prática com Grafos no Neo4j

Este projeto tem como objetivo criar uma **mini rede social** no banco de dados **Neo4j**, utilizando o modelo de grafos.
A atividade consiste em criar **10 perfis**, seus **relacionamentos**, **5 postagens**, **curtidas** e **comentários**, explorando os conceitos de nós e relacionamentos em um grafo.

---

## 1. Estrutura do Projeto

```
projeto_neo4j/
├── neo4j_social.cypher   # Script com os comandos Cypher do projeto
└── README.md              # Este arquivo
```

O arquivo `neo4j_social.cypher` contém todos os comandos necessários para criar os nós e relacionamentos exigidos pela atividade.

---

## 2. Requisitos

Antes de iniciar, certifique-se de ter:

* **Ubuntu 22.04** ou superior
* **Docker** instalado e em execução
* **Acesso à internet**

Se você ainda não possui o Docker instalado, siga as instruções abaixo.

---

## 3. Instalação do Docker no Ubuntu

Execute os seguintes comandos no terminal:

```bash
sudo apt update
sudo apt install -y ca-certificates curl gnupg lsb-release

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

echo \
"deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] \
https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io

# (Opcional) permitir executar docker sem sudo
sudo usermod -aG docker $USER
```

> Após adicionar o usuário ao grupo `docker`, reinicie a sessão (`logout/login`) para aplicar as permissões.

---

## 4. Executando o Neo4j com Docker

Dentro da pasta do projeto:

```bash
cd ~/projeto_neo4j

docker run --name neo4j-graph -p 7474:7474 -p 7687:7687 -d \
  -e NEO4J_AUTH=neo4j/password123 neo4j:latest
```

* O container será iniciado com usuário `neo4j` e senha `test`.
* As portas padrão serão expostas:

  * **7474** → Interface Web (Browser)
  * **7687** → Porta Bolt (usada pelo driver)

Verifique se o container está ativo:

```bash
docker ps
```

Para checar os logs:

```bash
docker logs -f neo4j-graph
```

---

## 5. Importando o Script Cypher

Execute o seguinte comando para importar o script da rede social:

```bash
docker exec -i neo4j-graph cypher-shell -u neo4j -p password123 < neo4j_social.cypher
```

Ao final, deve aparecer o retorno:

```
+----------------------+
| status               |
+----------------------+
| "IMPORTACAO COMPLETA" |
+----------------------+
```

---

## 6. Acessando o Neo4j Browser

Abra o navegador e acesse:

```
http://localhost:7474/browser/
```

* **Usuário:** neo4j
* **Senha:** password123

Após o login, você poderá executar consultas Cypher e visualizar o grafo criado.

---

## 7. Consultas e Capturas de Tela

### 7.1. Listar todos os usuários

Consulta:

```cypher
MATCH (u:Usuario) RETURN u;
```
![Listagem dos nós de usuários](/images_readme/listagem-dos-nos-de-usuarios.png)

---

### 7.2. Exibir todo o grafo

Consulta:

```cypher
MATCH (n) RETURN n LIMIT 200;
```

![Visualizar todo o grafo](/images_readme/visualizar-todo-o-grafo.png)

---

### 7.3. Mostrar postagens e autores

Consulta:

```cypher
MATCH (u:Usuario)-[:POSTOU]->(p:Post)
RETURN u.nome, p.texto;
```
![Listagem de postagns e autores](/images_readme/listagem-de-postagns-e-autores.png)

---

### 7.4. Mostrar curtidas

Consulta:

```cypher
MATCH (u:Usuario)-[:CURTIU]->(p:Post)
RETURN u.nome AS Usuario, p.texto AS Postagem;
```
![Ver curtidas nos posts](/images_readme/ver-curtidas-nos-posts.png)

---

### 7.5. Mostrar comentários

Consulta:

```cypher
MATCH (u:Usuario)-[:COMENTOU]->(c:Comentario)-[:EM]->(p:Post)
RETURN u.nome AS Autor, c.texto AS Comentario, p.texto AS Post;
```
![visualização dos comentarios nos posts](/images_readme/visualização-dos-comentarios-nos-posts.png)

---

## 8. Exportando todo Grafo

Para exibir todo o grafo:

```cypher
MATCH (n)
OPTIONAL MATCH (n)-[r]-()
RETURN n, r;
```


![grafo exportado](/images_readme/todo-grafo.png)

---

## 9. Parando e Removendo o Container (opcional)

Após concluir os testes, você pode parar e remover o container com:

```bash
docker stop neo4j-graph
docker rm neo4j-graph
```

---

## 10. Créditos

*Jonathan Bufon* -
Projeto desenvolvido como parte da disciplina **Banco de Dados II**, com o objetivo de aplicar o modelo de grafos no **Neo4j** utilizando **Docker** no Ubuntu Linux.
---
