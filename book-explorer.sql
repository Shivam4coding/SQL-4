/*
1) Add the activity details.
   a) Mention the topic as "SQL Sorting & Filtering".
   b) Mention the activity name as "Book Club Explorer".

2) Create the book table.
   a) Use `CREATE TABLE IF NOT EXISTS` to create the table safely.
   b) Add columns for book ID, title, genre, rating, pages, and publication year.
   c) Use `PRIMARY KEY` for unique book IDs.
   d) Use `NOT NULL` to require book details.

3) Insert book records.
   a) Add sample books with different genres, ratings, page counts, and years.
   b) Store Fantasy, Sci-Fi, and Adventure books.

4) Display all books.
   a) Use `SELECT *` to view every row and column.

5) Sort books using `ORDER BY`.
   a) Sort ratings from lowest to highest using `ASC`.
   b) Sort ratings from highest to lowest using `DESC`.
   c) Sort by genre first and rating second.

6) Limit the number of results.
   a) Use `LIMIT 3` to show the top three highest-rated books.
   b) Use `LIMIT 5` to show the five oldest books.

7) Group books by genre.
   a) Use `GROUP BY genre` to create groups.
   b) Use `COUNT(*)` to count books in each genre.
   c) Use `SUM(pages)` to find total pages per genre.
   d) Use `AVG(rating)` to find average ratings per genre.

8) Filter grouped results using `HAVING`.
   a) Find genres with more than two books.
   b) Find genres with an average rating of at least 8.5.
   c) Use `HAVING` after `GROUP BY` to filter summary results.
*/

CREATE TABLE IF NOT EXISTS book (
      book_id INT PRIMARY KEY,
      title TEXT NOT NULL,
      genre TEXT NOT NULL,
      rating REAL NOT NULL,
      pages INT NOT NULL,
      publication_year INT NOT NULL
);

INSERT INTO book VALUES
      (1, 'Dragon Quest', 'Fantasy', 9.2, 312, 2021),
      (2, 'Code Wizards', 'Sci-Fi', 8.5, 200, 2020),
      (3, 'Ocean Deep', 'Adventure', 7.8, 195, 2022),
      (4, 'Star Rangers', 'Sci-Fi', 9.5, 340, 2019),
      (5, 'Forest Secrets', 'Fantasy', 8.1, 228, 2023),
      (6, 'Robo City', 'Sci-Fi', 7.2, 260, 2021);

select * from book;

select title, rating from book order by rating asc;

select title, rating from book order by rating desc;

select title, genre, rating from book order by genre asc, rating desc;

select title, rating from book order by rating desc limit 3;

select title, publication_year from book order by publication_year asc limit 5;

select genre, count(*) as book_count from book group by genre;

select genre, sum(pages) as total_pages, avg(rating) as average_rating from book group by genre;

select genre, count(*) as book_count from book group by genre having count(*) > 2;

select genre, avg(rating) as average_rating from book group by genre having avg(rating) > 7;







