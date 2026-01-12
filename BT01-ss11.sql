USE social_network_pro;
-- 1. Tạo Stored Procedure
DELIMITER $$

CREATE PROCEDURE sp_get_posts_by_user (
    IN p_user_id INT
)
BEGIN
    SELECT 
        post_id    AS PostID,
        content    AS NoiDung,
        created_at AS ThoiGianTao
    FROM posts
    WHERE user_id = p_user_id
    ORDER BY created_at DESC;
END $$

DELIMITER ;

-- 2. Gọi Stored Procedure 
CALL sp_get_posts_by_user(1);

-- 3. Xóa Stored Procedure
DROP PROCEDURE IF EXISTS sp_get_posts_by_user;
