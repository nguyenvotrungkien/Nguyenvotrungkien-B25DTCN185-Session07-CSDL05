create table courses (
    id int primary key auto_increment,
    title varchar(100),
    price int
);
insert into courses (title, price) values
('sql basic', 300000),
('java core', 500000),
('python', 400000),
('data analyst', 450000),
('web dev', 350000);
-- dùng scalar subquery để lấy giá trung bình toàn bộ hệ thống
-- subquery trả về 1 giá trị duy nhất → dùng như hằng số cho mỗi dòng
-- không cần group by nên vẫn giữ được từng dòng khóa học
select title,price,price - (select avg(price) from courses) as price_difference from courses;