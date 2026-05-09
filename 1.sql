create database phongkham;
use phongkham;


create table appointments (
    appointment_id int primary key,
    patient_name varchar(100),
    appointment_date datetime,
    status varchar(20)
);

insert into appointments
values
(104, 'nguyen van an', '2026-07-10 08:30:00', 'pending'),
(105, 'tran thi binh', '2026-07-12 09:00:00', 'pending');

delimiter //
create trigger preventpastappointments
before update on appointments
for each row
begin

    if old.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'loi: khong the dat lich kham vao thoi diem trong qua khu';
    end if;

end //
delimiter ;
update appointments
set appointment_date = '2024-01-05 08:00:00'
where appointment_id = 104;
-- nó không ra soát ngày mới và cũ 
-- khong kiem tra ngày mới, chỉ kiểm tra lịch sử 

-- sửa
drop trigger if exists preventpastappointments;
delimiter //
create trigger preventpastappointments
before update on appointments
for each row
begin
    if new.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'khong duoc doi lich ve thoi gian trong qua khu';
    end if;
end //
delimiter ;

update appointments
set appointment_date = '2027-01-01 10:00:00'
where appointment_id = 104;
select * from appointments;