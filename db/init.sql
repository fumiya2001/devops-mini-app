CREATE TABLE IF NOT EXISTS person(
    person_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    sex CHAR(1) NOT NULL CHECK (sex IN ('M', 'F')),
    age INT NOT NULL CHECK (age >= 0)
);

INSERT INTO person (name, sex, age) VALUES
    ('Alice', 'F', 30),
    ('Bob', 'M', 25),
    ('Charlie', 'M', 35),
    ('Diana', 'F', 28);