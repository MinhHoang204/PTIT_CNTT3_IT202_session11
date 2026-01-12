-- 1. Sử dụng database
USE social_network_pro;

-- 2. Tạo stored procedure CreatePostWithValidation
DELIMITER $$

CREATE PROCEDURE CreatePostWithValidation(
    IN p_user_id INT,
    IN p_content TEXT,
    OUT result_message VARCHAR(255)
)
BEGIN
    -- Kiểm tra độ dài nội dung
    IF CHAR_LENGTH(p_content) < 5 THEN
        SET result_message = 'Nội dung quá ngắn';
    ELSE
        INSERT INTO posts (user_id, content, created_at)
        VALUES (p_user_id, p_content, NOW());

        SET result_message = 'Thêm bài viết thành công';
    END IF;
END $$
DELIMITER ;

-- 3. Gọi thủ tục – thử các trường hợp
-- Trường hợp 1: Nội dung quá ngắn
SET @result = '';
CALL CreatePostWithValidation(1, 'Hi', @result);
SELECT @result AS result_message;

-- Trường hợp 2: Nội dung hợp lệ
SET @result = '';
CALL CreatePostWithValidation(1, 'Đây là một bài viết hợp lệ', @result);
SELECT @result AS result_message;

-- 4. Kiểm tra kết quả insert
SELECT post_id, user_id, content, created_at
FROM posts
WHERE user_id = 1
ORDER BY created_at DESC;

-- 5. Xóa stored procedure
DROP PROCEDURE IF EXISTS CreatePostWithValidation;