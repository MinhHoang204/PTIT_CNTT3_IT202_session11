-- 1. Sử dụng database
USE social_network_pro;

--   2. Tạo stored procedure NotifyFriendsOnNewPost
DELIMITER $$

CREATE PROCEDURE NotifyFriendsOnNewPost(
    IN p_user_id INT,
    IN p_content TEXT
)
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_friend_id INT;
    DECLARE v_full_name VARCHAR(255);
    DECLARE v_post_id INT;

    /* Cursor lấy danh sách bạn bè đã accepted (2 chiều) */
    DECLARE friend_cursor CURSOR FOR
        SELECT 
            CASE
                WHEN user_id = p_user_id THEN friend_id
                ELSE user_id
            END AS friend_id
        FROM friends
        WHERE status = 'accepted'
          AND (user_id = p_user_id OR friend_id = p_user_id);

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    /* Lấy full_name người đăng bài */
    SELECT full_name
    INTO v_full_name
    FROM users
    WHERE user_id = p_user_id;

    /* Thêm bài viết mới */
    INSERT INTO posts (user_id, content, created_at)
    VALUES (p_user_id, p_content, NOW());

    /* Lấy post_id vừa tạo */
    SET v_post_id = LAST_INSERT_ID();

    /* Mở cursor */
    OPEN friend_cursor;

    read_loop: LOOP
        FETCH friend_cursor INTO v_friend_id;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        /* Không gửi thông báo cho chính mình */
        IF v_friend_id <> p_user_id THEN
            INSERT INTO notifications (user_id, type, message, created_at)
            VALUES (
                v_friend_id,
                'new_post',
                CONCAT(v_full_name, ' đã đăng một bài viết mới'),
                NOW()
            );
        END IF;
    END LOOP;

    CLOSE friend_cursor;

    /* Trả thông tin để kiểm tra */
    SELECT 
        v_post_id AS new_post_id,
        'Đăng bài và gửi thông báo thành công' AS result_message;
END $$
DELIMITER ;

-- 3. Gọi procedure để thêm bài viết mới
CALL NotifyFriendsOnNewPost(
    1,
    'Đây là bài viết mới được đăng và gửi thông báo cho bạn bè'
);

-- 4. Xem thông báo của bài viết vừa đăng
SELECT n.notification_id,
       n.user_id,
       n.type,
       n.message,
       n.created_at
FROM notifications n
JOIN friends f
  ON (f.user_id = n.user_id OR f.friend_id = n.user_id)
WHERE n.type = 'new_post'
ORDER BY n.created_at DESC;

-- 5. Xóa stored procedure
DROP PROCEDURE IF EXISTS NotifyFriendsOnNewPost;
