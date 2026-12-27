-- Fetch a user by primary key.
-- name: GetUser :one
SELECT id, email, display_name, bio
FROM users
WHERE id = ?;

-- Look up a user by email if present.
-- name: FindUserByEmail :opt
SELECT id, email, display_name, bio
FROM users
WHERE email = ?;

-- List all users in deterministic id order.
-- name: ListUsers :many
SELECT id, email, display_name, bio
FROM users
ORDER BY id ASC;

-- Count total users (scalar :one).
-- name: CountUsers :one
SELECT COUNT(*) FROM users;

-- Fetch a user's display_name (scalar :opt).
-- name: GetDisplayName :opt
SELECT display_name FROM users WHERE id = ?;

-- Create a user (3 params -> generates CreateUserParams struct).
-- name: CreateUser :returning_one
INSERT INTO users (email, display_name, bio)
VALUES (?, ?, sqlc.narg('bio'))
RETURNING id, email, display_name, bio;

-- Fetch users matching a dynamic list of IDs via sqlc.slice.
-- name: FindUsersByIds :many
SELECT id, email, display_name, bio
FROM users
WHERE id IN (sqlc.slice('ids'))
ORDER BY id ASC;

-- Update a user's bio and return rows changed.
-- name: UpdateUserBio :execrows
UPDATE users
SET bio = ?
WHERE id = ?;

-- Delete a user by primary key.
-- name: DeleteUser :exec
DELETE FROM users
WHERE id = ?;
