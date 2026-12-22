--Names of all people who starred in a movie in which Kevin Bacon also starred
SELECT DISTINCT people.name
FROM people
JOIN stars ON people.id = stars.person_id
WHERE stars.movie_id IN
(
    SELECT s.movie_id
    FROM stars AS s
    JOIN people AS p ON s.person_id = p.id
    WHERE p.name = 'Kevin Bacon' AND p.birth = 1958
)
AND people.id !=
(
    SELECT id
    FROM people
    WHERE name = 'Kevin Bacon' AND birth = 1958
);
