DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Cập nhật trạng thái lịch khám thành "Đã hủy"
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id;
END //

DELIMITER ;

CALL CancelAppointment(2);
-- Tuy không sai cú pháp nhưng trong mệnh đề WHERE thì thiếu điều kiện kiểm tra trạng thái có phải là 'Pending'
-- Lỗi logic đó gây ra việc có thể cập nhật trạng thái thành 'Cancelled' khi người dùng truyền một id người dùng vào bất kể người đó đã 'Cancelled' hay đã khám xong là 'Success'

DROP PROCEDURE CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- Cập nhật trạng thái lịch khám thành "Đã hủy"
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id AND appointment_status = 'Pending';
END //

DELIMITER ;