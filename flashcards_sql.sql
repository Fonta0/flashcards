-- =========================================
-- Projeto: Sistema de Flashcards e Quizzes
-- Autor: João Fontão
-- =========================================

-- 1. Usuários
CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    avatar_url VARCHAR(255),
    bio TEXT,
    provider VARCHAR(50) DEFAULT 'email',
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
    last_login TIMESTAMP
);

-- 2. Decks (Baralhos)
CREATE TABLE decks (
    deck_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 3. Flashcards
CREATE TABLE flashcards (
    flashcard_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    conteudo_frente TEXT NOT NULL,
    conteudo_verso TEXT NOT NULL,
    imagem_url VARCHAR(255),
    question_id UUID,
    nivel_memorizacao INTEGER DEFAULT 0 CHECK (nivel_memorizacao >= 0),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
    ultima_revisao TIMESTAMP
);

-- 4. Relação Deck ↔ Flashcards (Muitos-para-Muitos)
CREATE TABLE deck_flashcards (
    deck_id UUID NOT NULL REFERENCES decks(deck_id) ON DELETE CASCADE,
    flashcard_id UUID NOT NULL REFERENCES flashcards(flashcard_id) ON DELETE CASCADE,
    PRIMARY KEY (deck_id, flashcard_id)
);

-- 5. Tags / Categorias
CREATE TABLE tags (
    tag_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL,
    descricao TEXT
);

-- Relação Decks ↔ Tags
CREATE TABLE deck_tags (
    deck_id UUID NOT NULL REFERENCES decks(deck_id) ON DELETE CASCADE,
    tag_id UUID NOT NULL REFERENCES tags(tag_id) ON DELETE CASCADE,
    PRIMARY KEY (deck_id, tag_id)
);

-- Relação Flashcards ↔ Tags
CREATE TABLE flashcard_tags (
    flashcard_id UUID NOT NULL REFERENCES flashcards(flashcard_id) ON DELETE CASCADE,
    tag_id UUID NOT NULL REFERENCES tags(tag_id) ON DELETE CASCADE,
    PRIMARY KEY (flashcard_id, tag_id)
);

-- 6. Questões
CREATE TABLE questions (
    question_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    enunciado TEXT NOT NULL,
    materia VARCHAR(100),
    nivel_dificuldade VARCHAR(50) CHECK (nivel_dificuldade IN ('Fácil', 'Médio', 'Difícil')),
    exam_id UUID,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 7. Alternativas
CREATE TABLE alternatives (
    alternative_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    question_id UUID NOT NULL REFERENCES questions(question_id) ON DELETE CASCADE,
    texto TEXT NOT NULL,
    correta BOOLEAN NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 8. Provas (Exams)
CREATE TABLE exams (
    exam_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome VARCHAR(100) NOT NULL,
    data_aplicacao DATE,
    banca_organizadora VARCHAR(100),
    descricao TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 9. Quizzes
CREATE TABLE quizzes (
    quiz_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    data_inicio TIMESTAMP DEFAULT NOW(),
    data_fim TIMESTAMP,
    pontuacao DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT NOW()
);

-- 10. Respostas de Quiz
CREATE TABLE quiz_answers (
    quiz_answer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    quiz_id UUID NOT NULL REFERENCES quizzes(quiz_id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES questions(question_id) ON DELETE CASCADE,
    resposta_usuario TEXT,
    correta BOOLEAN,
    data_resposta TIMESTAMP DEFAULT NOW()
);

-- 11. Comentários (Polimórficos)
CREATE TABLE comments (
    comment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    conteudo TEXT NOT NULL,
    target_type VARCHAR(50) NOT NULL, -- Ex.: "flashcard", "quiz"
    target_id UUID NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);
