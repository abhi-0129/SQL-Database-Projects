-- Insert members (avoid duplicates)
INSERT IGNORE INTO members (member_name, email) VALUES
('Abhay Sharma', 'abhay@gmail.com'),
('Rahul Verma', 'rahul@gmail.com');

-- Insert books (avoid duplicates)
INSERT IGNORE INTO books (title, author, available_copies) VALUES
('Clean Code', 'Robert Martin', 5),
('Effective Java', 'Joshua Bloch', 3);

-- Insert book issue records
INSERT INTO book_issues (member_id, book_id, issue_date, return_date)
SELECT 1, 1, '2024-01-10', '2024-01-20'
WHERE NOT EXISTS (
    SELECT 1 FROM book_issues
    WHERE member_id = 1 AND book_id = 1 AND issue_date = '2024-01-10'
);

INSERT INTO book_issues (member_id, book_id, issue_date, return_date)
SELECT 2, 2, '2024-01-12', NULL
WHERE NOT EXISTS (
    SELECT 1 FROM book_issues
    WHERE member_id = 2 AND book_id = 2 AND issue_date = '2024-01-12'
);
