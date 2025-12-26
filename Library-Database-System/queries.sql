-- All issued books with member names
SELECT m.member_name, b.title, i.issue_date, i.return_date
FROM book_issues i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id;

-- Currently issued books (not returned)
SELECT m.member_name, b.title
FROM book_issues i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id
WHERE i.return_date IS NULL;

-- Total books count
SELECT title, available_copies
FROM books;
