USE LibraryDB;

------------------------------------------------
-- 1. Count total books in the library
------------------------------------------------
SELECT COUNT(*) AS total_books
FROM Books;

------------------------------------------------
-- 2. Count books by category (GROUP BY)
------------------------------------------------
SELECT category_id, COUNT(*) AS books_in_category
FROM Books
GROUP BY category_id;

------------------------------------------------
-- 3. Average published year of books
------------------------------------------------
SELECT AVG(published_year) AS avg_year
FROM Books;

------------------------------------------------
-- 4. Count members who borrowed books
------------------------------------------------
SELECT member_id, COUNT(*) AS books_borrowed
FROM Loans
GROUP BY member_id;

------------------------------------------------
-- 5. Count books each author has written
------------------------------------------------
SELECT author_id, COUNT(*) AS books_written
FROM BookAuthors
GROUP BY author_id;

------------------------------------------------
-- 6. Group books by published year ranges using HAVING
------------------------------------------------
SELECT published_year, COUNT(*) AS books_count
FROM Books
GROUP BY published_year
HAVING COUNT(*) >= 1;

------------------------------------------------
-- 7. SUM example: total books borrowed (Loan count)
------------------------------------------------
SELECT COUNT(*) AS total_loans
FROM Loans;

------------------------------------------------
-- 8. DISTINCT count of categories used
------------------------------------------------
SELECT COUNT(DISTINCT category_id) AS distinct_categories
FROM Books;

------------------------------------------------
-- 9. ROUND example
------------------------------------------------
SELECT ROUND(AVG(published_year), 0) AS rounded_avg_year
FROM Books;

------------------------------------------------
-- 10. Combine GROUP BY + ORDER BY
------------------------------------------------
SELECT category_id, COUNT(*) AS books
FROM Books
GROUP BY category_id
ORDER BY books DESC;
