CREATE DATABASE  HospitalDB;
USE HospitalDB;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
-- Lôi logic: Đang lầy ngày cũ ra so sánh với hiện tại thay vì kiểm tra ngày mới
IF OLD.appointment_date < NOW( ) THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lôi: Không thể đặt lịch khám vào thời điem trong quá
khứ!';
END IF;
END //

DELIMITER ;

-- xoa data cu 
DROP TRIGGER IF EXISTS PreventPastAppointments;

-- data da sua
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong the dat lich trong qua khu!';
    END IF;
END //

DELIMITER ;

-- update 
UPDATE Appointments
SET appointment_date = '2020-01-01 08:00:00'
WHERE appointment_id = 1;