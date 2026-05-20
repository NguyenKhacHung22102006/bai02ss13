UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
/*
Để kiểm tra xem một lịch khám trong quá khứ đã hoàn thành hay chưa, bạn phải dùng đối tượng OLD.
Vì OLD chứa trạng thái hiện tại của bản ghi trước khi bị ghi đè, giúp bạn biết chính xác lịch khám đó đã ở trạng thái 'Completed' từ trước hay chưa để quyết định việc bảo vệ dữ liệu.
*/
DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám này!';
    END IF;
END //
DELIMITER ;