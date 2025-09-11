-- Création de la table tasks
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);
-- Insertion de données initiales
INSERT INTO tasks (title, completed) VALUES
('First Task', FALSE),
('Second Task', TRUE),
('Third Task', FALSE);
