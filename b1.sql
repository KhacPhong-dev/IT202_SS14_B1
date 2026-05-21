-- Phần A

update Appointments
set appointment_date = '2025-01-15 09:00:00'
where appointment_id = 104;

-- Phần B

drop trigger if exists PreventPastAppointments;

delimiter //

create trigger PreventPastAppointments
before update
on Appointments
for each row
begin
    if NEW.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'Khong duoc doi lich kham ve qua khu';
    end if;
end //

delimiter ;