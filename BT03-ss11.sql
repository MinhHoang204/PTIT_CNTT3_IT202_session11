-- 1. Sử dụng database
USE social_network_pro;

-- 2. Tạo stored procedure CalculateBonusPoints
DELIMITER $$

CREATE PROCEDURE CalculateBonusPoints(
    IN p_user_id INT,
    INOUT p_bonus_points INT
)
BEGIN
    DECLARE post_count INT DEFAULT 0;

    -- Đếm số lượng bài viết của user
    SELECT COUNT(*) 
    INTO post_count
    FROM posts
    WHERE user_id = p_user_id;

    -- Cộng điểm thưởng theo điều kiện
    IF post_count >= 20 THEN
        SET p_bonus_points = p_bonus_points + 100;
    ELSEIF post_count >= 10 THEN
        SET p_bonus_points = p_bonus_points + 50;
    END IF;
END $$

DELIMITER ;

-- 3. Gọi stored procedure
-- Khởi tạo điểm ban đầu
SET @bonus_points = 100;
-- Gọi thủ tục (ví dụ user_id = 2)
CALL CalculateBonusPoints(2, @bonus_points);

-- 4. Xem kết quả điểm thưởng
SELECT @bonus_points AS bonus_points;

-- 5. Xóa stored procedure
DROP PROCEDURE IF EXISTS CalculateBonusPoints;