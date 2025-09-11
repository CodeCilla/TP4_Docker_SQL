-- Create table tasks
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);
-- Insert initial data into tasks table
INSERT INTO tasks (title, completed) VALUES
('First Task', FALSE),
('Second Task', TRUE),
('Third Task', FALSE);
