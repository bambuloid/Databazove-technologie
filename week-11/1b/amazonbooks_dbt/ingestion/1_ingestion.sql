\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.occupations(
    occupation_id TEXT, name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.education_levels(
    education_id TEXT, name TEXT,
    _source_file TEXT DEFAULT 'education_levels.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.users(
    user_id TEXT, f_name TEXT, l_name TEXT, age TEXT, gender TEXT, occupation_id TEXT, education_id TEXT,
    _source_file TEXT DEFAULT 'users.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.books(
    isbn TEXT, title TEXT, author TEXT, release_year TEXT, publisher TEXT,
    _source_file TEXT DEFAULT 'books.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

CREATE TABLE IF NOT EXISTS bronze.ratings(
    isbn TEXT, user_id TEXT, rating TEXT, rated_at TEXT,
    _source_file TEXT DEFAULT 'ratings.csv', _loaded_at TIMESTAMPTZ DEFAULT now());

BEGIN;
TRUNCATE bronze.occupations, bronze.education_levels, bronze.users, bronze.books, bronze.ratings;

\COPY bronze.occupations(occupation_id,name) FROM 'data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.education_levels(education_id,name) FROM 'data/education_levels.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.users(user_id,f_name,l_name,age,gender,occupation_id,education_id) FROM 'data/users.csv' WITH (FORMAT CSV, HEADER TRUE)
\COPY bronze.books(isbn,title,author,release_year,publisher) FROM 'data/books.csv' WITH (FORMAT CSV, HEADER TRUE, ENCODING 'LATIN1')
\COPY bronze.ratings(isbn,user_id,rating,rated_at) FROM 'data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE)

COMMIT;