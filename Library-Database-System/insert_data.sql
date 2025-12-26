INSERT INTO members (member_name, email) VALUES
('Abhay Sharma', 'abhay@gmail.com'),
('Rahul Verma', 'rahul@gmail.com');

INSERT INTO books (title, author, available_copies) VALUES
('Clean Code', 'Robert Martin', 5),
('Effective Java', 'Joshua Bloch', 3);

INSERT INTO book_issues (member_id, book_id, issue_date, return_date) VALUES
(1, 1, '2024-01-10', '2024-01-20'),
(2, 2, '2024-01-12', NULL);
