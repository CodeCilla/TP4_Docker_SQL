-- Création de la table tasks
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);
-- Insertion de données initiales
INSERT INTO tasks (title, completed) VALUES
('Task 1', FALSE),
('Task 2', TRUE),
('Task 3', FALSE);
