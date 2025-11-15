-- Tạo bảng Users
CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    username VARCHAR(100) NOT NULL
);
INSERT INTO Users (email, username) VALUES
('john@example.com', 'john_doe'),
('mary@example.com', 'mary_smith'),
('peter@example.com', 'peter_parker'),
('alice@example.com', 'alice_wonder'),
('bob@example.com', 'bob_builder'),
('charlie@example.com', 'charlie_brown'),
('diana@example.com', 'diana_prince'),
('emma@example.com', 'emma_watson'),
('frank@example.com', 'frank_castle'),
('grace@example.com', 'grace_hopper');
Create index idx_users_email_hash on Users using hash(email);
Explain analyze SELECT * FROM Users WHERE email = 'example@example.com';