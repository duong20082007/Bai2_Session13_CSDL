-- DELIMITER //

-- CREATE TRIGGER PreventStatusRevert
-- BEFORE UPDATE ON Appointments
-- FOR EACH ROW
-- BEGIN
-- -- Lôi logic: Dùng NEW thay vì OLD khiến toàn bộ hệ thống bị "tê liệt"
-- IF NEW.status = 'Completed' THEN
-- SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lôi: Không được phép thao tác trên lịch khẩm
-- nay!'EŅD IF;
-- END //

-- DELIMITER ;

UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104;

-- Phân tích: 
-- NEW.status = 'Completed' hễ có ai đó cố gắng cập nhật lịch khám thành trạng thái 'Completed', hệ thống sẽ hiểu nhầm là vi phạm quy tắc và chặn đứng lại ngay lập tức

-- Sửa 
DROP TRIGGER PreventStatusRevert;

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SET NEW.status = OLD.status;
    END IF;
END //
DELIMITER ;