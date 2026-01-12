--  1. Sử dụng database
USE social_network_pro;

--   2. Tạo stored procedure tính tổng like của 1 bài viết
DELIMITER $$

CREATE PROCEDURE CalculatePostLikes(
    IN p_post_id INT,
    OUT total_likes INT
)
BEGIN
    SELECT COUNT(*) 
    INTO total_likes
    FROM likes
    WHERE post_id = p_post_id;
END $$
DELIMITER ;

-- 3. Gọi stored procedure và lấy giá trị OUT
-- Khai báo biến để nhận kết quả
SET @total_likes = 0;

-- Gọi thủ tục với post_id cụ thể (ví dụ: post_id = 3)
CALL CalculatePostLikes(3, @total_likes);

-- Truy vấn kết quả
SELECT @total_likes AS total_likes;

-- 4. Xóa stored procedure
DROP PROCEDURE IF EXISTS CalculatePostLikes;