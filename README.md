# Sistema de Mapeamento de Cidades

## Sobre o Projeto

O Sistema de Mapeamento de Cidades é uma aplicação desenvolvida em Java com interface gráfica Swing
que permite cadastrar cidades, cadastrar estradas entre elas e realizar buscas de caminhos utilizando
os algoritmos de grafos **Breadth-First Search (BFS)** e **Depth-First Search (DFS)**.

O projeto foi desenvolvido como Trabalho Final da disciplina de Estruturas de Dados
do curso de Análise e Desenvolvimento de Sistemas.

---

## Objetivos

- Aplicar os conceitos de Grafos.
- Implementar uma matriz de adjacência.
- Desenvolver os algoritmos BFS e DFS.
- Construir uma interface gráfica utilizando Java Swing.
- Organizar o projeto utilizando arquitetura em camadas.

---

## Tecnologias Utilizadas

- Java 21
- Java Swing
- IntelliJ IDEA
- Programação Orientada a Objetos
- Estrutura de Dados
- Grafos
- Git
- GitHub

---

## Estrutura do Projeto

```
src/main/java
│
├── app
│   └── Main.java
│
├── exception
│   ├── CidadeDuplicadaException.java
│   ├── CidadeInvalidaException.java
│   ├── CidadeNaoEncontradaException.java
│   └── EstradaDuplicadaException.java
│
├── model
│   ├── Cidade.java
│   └── Grafo.java
│
├── service
│   ├── Busca.java
│   ├── BuscaBFS.java
│   └── BuscaDFS.java
│
└── view
    ├── PainelBusca.java
    ├── PainelCadastroCidade.java
    ├── PainelCadastroEstrada.java
    ├── PainelListaCidades.java
    ├── PainelResultado.java
    ├── PainelVisualizacaoGrafo.java
    └── TelaPrincipal.java
```

---
## Tratamento de Exceções

O projeto utiliza exceções personalizadas para validação das regras de negócio:

- CidadeDuplicadaException
- CidadeNaoEncontradaException
- EstradaDuplicadaException
- CidadeInvalidaException
---

## Funcionalidades

- Cadastro de cidades.
- Cadastro de estradas.
- Listagem das cidades cadastradas.
- Busca de caminhos utilizando BFS.
- Busca de caminhos utilizando DFS.
- Exibição do caminho encontrado.
- Validação dos dados informados pelo usuário.

---

## Algoritmos Utilizados

### Breadth-First Search (BFS)

A busca em largura percorre o grafo nível por nível, garantindo encontrar o menor caminho em quantidade de arestas.
Estrutura utilizada:

- Queue (Fila)

---

### Depth-First Search (DFS)

A busca em profundidade percorre um caminho até o final antes de retornar para explorar outras possibilidades.
Estrutura utilizada:

- Stack (Pilha)

---

## Interface do Sistema

O sistema possui:

- Cadastro de cidades;
- Cadastro de estradas;
- Área de busca;
- Área de resultados.

### Tela inicial

![Interface inicial](docs/interface.png)

---

## Como Executar

### Requisitos

- JDK 21
- IntelliJ IDEA (com suporte a Maven)

### 1. Clonar o repositório

```bash
git clone https://github.com/RubensDutra/mapa-cidades-grafos-java.git
```

### 2. Abrir e executar pelo IntelliJ IDEA

1. Abra a pasta do projeto com **File → Open**.
2. Confira o **Project SDK** em **File → Project Structure** (JDK 21).
3. No painel **Maven**, execute **Lifecycle → package**.
4. Execute a classe `src/main/java/app/Main.java`.

### 3. Executar pelo terminal

Após o `package`, o arquivo executável é gerado em `target/`:

```bash
java -jar target/mapa-cidades-grafos-java-1.0.0.jar
```

---

## Exemplos de Busca

Grafo de exemplo com as cidades São Luis, Teresina, Fortaleza e São Paulo, e as estradas
São Luis–Teresina, Teresina–Fortaleza, Fortaleza–São Paulo e São Luis–Fortaleza.

### Busca BFS: São Luis → São Paulo

![Busca BFS](docs/grafo-bfs.png)

O BFS procura o menor número de estradas. Caminho encontrado:

**São Luis → Fortaleza → São Paulo** (2 trechos, destacado em azul)

### Busca DFS: São Luis → São Paulo

![Busca DFS](docs/grafo-dfs.png)

O DFS segue cada caminho até o fim antes de voltar. Caminho encontrado:

**São Luis → Teresina → Fortaleza → São Paulo** (3 trechos, destacado em verde)

Os dois algoritmos encontram caminhos válidos, mas o BFS garante o menor número de trechos, enquanto
o DFS pode encontrar um caminho mais longo, dependendo da ordem em que as estradas foram cadastradas.

---

## Conceitos Aplicados

- Programação Orientada a Objetos
- Encapsulamento
- Interfaces
- Polimorfismo
- Grafos
- Matriz de Adjacência
- Breadth-First Search (BFS)
- Depth-First Search (DFS)
- Java Swing
- Arquitetura em Camadas

---

## Melhorias Futuras

- Persistência dos dados em banco de dados.
- Remoção de cidades.
- Remoção de estradas.
- Grafo ponderado.
- Busca pelo menor custo.

---

## Autor

**Rubens Dutra**

Acadêmico de Análise e Desenvolvimento de Sistemas.

GitHub:

https://github.com/RubensDutra