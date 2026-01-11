use social_network_pro;

-- Tạo chỉ mục có tên idx_hometown trên cột hometown của bảng users
CREATE INDEX idx_hometown ON users (hometown);


-- Viết một câu truy vấn để tìm tất cả các người dùng (users) có hometown là "Hà Nội"
-- Kết hợp với bảng posts để hiển thị thêm post_id và content về các lần đăng bài. 
-- Sắp xếp danh sách theo username giảm dần và giới hạn kết quả chỉ hiển thị 10 bài đăng đầu tiên.
EXPLAIN ANALYZE
SELECT
  u.user_id,
  u.username,
  u.hometown,
  p.post_id,
  p.content
FROM users u
JOIN posts p
  ON p.user_id = u.user_id
WHERE u.hometown = 'Hà Nội'
ORDER BY u.username DESC
LIMIT 10;


-- Sử dụng EXPLAIN ANALYZE để kiểm tra lại kế hoạch thực thi trước và sau khi có chỉ mục.