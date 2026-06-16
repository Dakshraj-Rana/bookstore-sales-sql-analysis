CREATE DATABASE bookstore_project1;
USE bookstore_project1;

SELECT * FROM BOOKS;

SELECT * FROM RATINGS;

--Top-Selling Books by Gross Sales
SELECT 
b.book_name, 
r.gross_sales 
FROM books b
JOIN ratings r ON b.book_id = r.book_id
ORDER BY r.gross_sales DESC
LIMIT 10;

--Average Rating by Genre
SELECT 
b.genre, 
ROUND(AVG(r.book_average_rating), 2) AS avg_genre_rating
FROM books b
JOIN ratings r ON b.book_id = r.book_id
GROUP BY b.genre
ORDER BY avg_genre_rating DESC;

--Publishers with Highest Revenue
WITH PublisherStats AS (
    SELECT 
        b.publisher, 
        SUM(r.publisher_revenue) AS total_revenue
    FROM books b
    JOIN ratings r ON b.book_id = r.book_id
    GROUP BY b.publisher
)
SELECT 
    publisher, 
    total_revenue,
    RANK() OVER(ORDER BY total_revenue DESC) as revenue_rank
FROM PublisherStats;

--High-Rated Books Published in 2012
 SELECT 
    b.book_name, 
    r.book_average_rating 
FROM books b
JOIN ratings r ON b.book_id = r.book_id
WHERE b.publishing_year = 2012;

--Prolific Authors and Their Ratings
WITH AuthorBookCount AS (
    SELECT 
        b.author, 
        COUNT(b.book_id) AS total_books, 
        AVG(r.author_rating) AS avg_rating
    FROM books b
    JOIN ratings r ON b.book_id = r.book_id
    GROUP BY b.author
)
SELECT * FROM AuthorBookCount 
WHERE total_books > 1 
ORDER BY avg_rating DESC;

--Hidden Gems: High Rating, Low Sales
SELECT 
    b.book_name, 
    b.author,
    r.book_average_rating, 
    r.units_sold
FROM books b
JOIN ratings r ON b.book_id = r.book_id
WHERE r.book_average_rating >= 4.0 
  AND r.units_sold < 1000
ORDER BY r.book_average_rating DESC;

--Profit Margin per Book
SELECT 
    b.book_name, 
    r.gross_sales, 
    r.publisher_revenue,
    (r.gross_sales - r.publisher_revenue) AS profit_margin
FROM books b
JOIN ratings r ON b.book_id = r.book_id
ORDER BY profit_margin DESC;

--Most Rated English Books
SELECT b.book_name, r.book_ratings_count 
FROM books b 
JOIN ratings r ON b.book_id = r.book_id 
WHERE b.language_code = 'en' 
ORDER BY r.book_ratings_count DESC 
LIMIT 5;

--Sales By Publishing Year
SELECT b.publishing_year, SUM(r.units_sold) AS total_units_sold, SUM(r.gross_sales) AS total_revenue 
FROM books b 
JOIN ratings r ON b.book_id = r.book_id 
GROUP BY b.publishing_year 
ORDER BY b.publishing_year ASC;

--Author Rating > Book Rating
SELECT b.book_name, b.author, r.author_rating, r.book_average_rating 
FROM books b 
JOIN ratings r ON b.book_id = r.book_id 
WHERE r.author_rating > r.book_average_rating;