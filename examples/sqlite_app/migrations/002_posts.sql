-- +tofu Up
CREATE TABLE posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    author_id INTEGER NOT NULL REFERENCES users(id),
    title TEXT NOT NULL,
    published INTEGER NOT NULL DEFAULT 0
);

-- +tofu Down
DROP TABLE posts;
