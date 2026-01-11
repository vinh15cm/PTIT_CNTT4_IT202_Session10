
use social_network_pro;
-- Composite Index: tìm post năm 2026 của user_id = 1
EXPLAIN ANALYZE
SELECT post_id, content, created_at
FROM posts
WHERE user_id = 1
  AND created_at >= '2026-01-01'
  AND created_at <  '2027-01-01';
  
CREATE INDEX idx_created_at_user_id
ON posts (created_at, user_id);

EXPLAIN ANALYZE
SELECT post_id, content, created_at
FROM posts
WHERE user_id = 1
  AND created_at >= '2026-01-01'
  AND created_at <  '2027-01-01';
  
-- Unique Index: tìm user có email = 'an@gmail.com'
EXPLAIN ANALYZE
SELECT user_id, username, email
FROM users
WHERE email = 'an@gmail.com';
SHOW INDEX FROM users;

EXPLAIN ANALYZE
SELECT user_id, username, email
FROM users
WHERE email = 'an@gmail.com';


-- 4,xóa chỉ mục
DROP INDEX idx_created_at_user_id ON posts;
DROP INDEX idx_email ON users;


