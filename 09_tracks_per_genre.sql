SELECT
    Genre.Name AS genre,
    COUNT(Track.TrackId) AS number_of_tracks
FROM Genre
JOIN Track ON Genre.GenreId = Track.GenreId
GROUP BY Genre.Name
ORDER BY number_of_tracks DESC
LIMIT 10;
