-- Insert a post and return it.
-- name: CreatePost :returning_one
INSERT INTO posts (author_id, title, published)
VALUES (?, ?, ?)
RETURNING id, author_id, title, published;

-- List users with their optional post title (tests LEFT JOIN nullability + COALESCE).
-- name: ListUsersWithPosts :many
SELECT
    u.id AS user_id,
    u.email,
    p.title AS post_title,
    COALESCE(p.published, 0) AS is_published
FROM users u
LEFT JOIN posts p ON p.author_id = u.id
ORDER BY u.id ASC, p.id ASC;
