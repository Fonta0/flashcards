# Sistema de Flashcards e Quizzes

Este projeto consiste em um sistema de **gerenciamento de flashcards e quizzes**, voltado para estudos e revisão de conteúdos educativos. O sistema permite criar decks, adicionar flashcards, organizar por tags, criar quizzes, associar questões de provas e acompanhar métricas de desempenho dos usuários.

## Funcionalidades

- Cadastro e gerenciamento de usuários
- Criação de decks e flashcards
- Organização por tags
- Criação de quizzes com pontuação automática
- Associação de flashcards a questões de provas
- Registro de comentários polimórficos (flashcards e quizzes)
- Monitoramento do nível de memorização dos flashcards

## Tecnologias Utilizadas

- PostgreSQL
- SQL para consultas e métricas
- Modelagem relacional com integridade referencial

## Estrutura do Banco de Dados

- **users** — usuários do sistema  
- **decks** — baralhos de flashcards  
- **flashcards** — cartões de estudo  
- **tags** — categorias e tópicos  
- **questions** — questões de prova  
- **alternatives** — alternativas das questões  
- **exams** — provas  
- **quizzes** — quizzes gerados  
- **quiz_answers** — respostas dos usuários  
- **comments** — comentários polimórficos

## Como Usar

1. Clone o repositório:
```bash
git clone https://github.com/seu-usuario/Sistema-Flashcards-Quizzes.git
