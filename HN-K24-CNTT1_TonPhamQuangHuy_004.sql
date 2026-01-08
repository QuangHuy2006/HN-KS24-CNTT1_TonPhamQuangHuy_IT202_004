create database hackathon;
use hackathon;
set foreign_key_checks = 0;
create table User(
	user_id varchar(5) primary key,
    user_name varchar(100) not null,
    user_email varchar(100) not null unique,
    user_phone varchar(15) not null unique
);

create table Product(
	product_id varchar(5) primary key,
    product_name varchar(150) not null,
    product_price decimal(10,2) not null,
    stock_quantity int not null
);

create table Orders(
	order_id int primary key auto_increment,
    user_id varchar(5) not null,
    order_date date not null,
    total_price decimal(10,2) not null,
    order_status varchar(20) not null,
    foreign key(user_id) references
    User(user_id)
);

create table Order_detail(
	order_detail_id int primary key auto_increment,
    order_id int not null,
    product_id varchar(5) not null,
    quantity int not null,
    unit_price decimal(10,2) not null,
    foreign key(order_id) references
    Orders(order_id),
    foreign key(product_id) references
    Product(product_id)
);

-- Thêm dữ liệu vào bảng User
insert into User(user_id, user_name, user_email, user_phone) values
('U001','Nguyễn Văn An','an.nguyen@gmail.com','0912345678'),
('U002','Trần Thị Bích','bich.tran@gmail.com','0923456789'),
('U003','Lê Hoàng Minh','minh.le@gmail.com','0934567890'),
('U004','Phạm Thu Hà','ha.pham@gmail.com','0945678901'),
('U005','Võ Quốc Huy','huy.vo@gmail.com','0956789012');

-- Thêm dữ liệu vào bảng Product
insert into Product(product_id, product_name, product_price, stock_quantity) values
('P001','Áo thun nam',199000,50),
('P002','Quần jean nữ',399000,40),
('P003','Giày sneaker',899000,30),
('P004','Túi xách thời trang',599000,20),
('P005','Đồng hồ đeo tay',1299000,15);

-- Thêm dữ liệu vào bảng Orders
insert into Orders(user_id, order_date, total_price, order_status) values
('U001','2025-03-01',1098000,'Completed'),
('U002','2025-03-02',399000,'Completed'),
('U003','2025-03-03',1798000,'Processing'),
('U001','2025-03-04',599000,'Cancelled'),
('U004','2025-03-05',1299000,'Pending');

-- Thêm dữ liệu vào bảng Order_detail
insert into Order_detail(order_id, product_id, quantity, unit_price) values
('1','P001',2,'199000'),
('2','P003',1,'899000'),
('3','P002',1,'399000'),
('4','P005',1,'1299000'),
('5','P004',1,'599000');

-- 1.3:  Cập nhật thông tin người dùng. Hãy viết câu lệnh cập nhật số điện thoại của người dùng có user_id = 'U003' thành "096532628".
update User set user_phone = '096532628' where user_id = 'U003';

-- 1.4: Do khách hàng đã huỷ đơn hàng có  order_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật order_status thành "Cancelled".
update Orders set order_status = 'Cancelled' where order_id = 3;

-- 1.5: Viết câu lệnh xóa tất cả các bản ghi trong bảng Order có order_status là "Cancelled" và order_date trước ngày "2025-03-04".
delete from Orders where order_status = 'Cancelled' or order_date < '2025-03-04';

-- 2.6:  Liệt kê danh sách các đơn hàng gồm các cột: order_id, order_date, order_status có trạng thái là 'Completed' và ngày đặt hàng sau ngày “2025-03-01”.
select order_id, order_date, order_status from Orders where order_status = 'Completed';

-- 2.7:  Lấy thông tin user_name, user_phone, user_email, của những người dùng có số điện thoại bắt đầu bằng “09”.
select user_name, user_phone, user_email from User where user_phone like '09%';

-- 2.8: Hiển thị danh sách tất cả các đơn hàng gồm: order_id, user_id, order_date. Kết quả sắp xếp theo (order_date) giảm dần.
select order_id, user_id, order_date from Orders order by order_date desc;

-- 2.9: Lấy 3 bản ghi đầu tiên trong bảng Order có order_status là 'Completed'.
select * from Orders where order_status = 'Completed' limit 3;

-- 2.10: Hiển thị thông tin gồm mã người dùng (user_id) và tên người dùng (user_name) từ bảng User, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
select user_name, user_phone, user_email from User limit 3 offset 1;

-- 3.11: Hiển thị danh sách đơn hàng gồm: order_id, user_name (từ bảng User), order_date và total_price. Chỉ lấy những đơn hàng có order_status = 'Completed'.
select t1.order_id, t2.user_name, t1.order_date, t1.total_price
from Orders t1
left join User t2 on t2.user_id = t1.user_id
where t1.order_status = 'Completed';

-- 3.12: Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng (nếu có). Kết quả phải bao gồm cả những sản phẩm chưa từng được bán.
select t1.product_id, t1.product_name, t2.order_id
from Product t1
left join Order_detail t2 on t2.product_id = t1.product_id;

-- 3.13: Tính tổng số đơn hàng theo từng (order_status). Kết quả hiển thị 2 cột: order_status và Total_Order.
select order_status, count(order_status) as 'total_order'
from Orders
group by order_status;

-- 3.14: Thống kê số lượng đơn hàng của mỗi người dùng. Hiển thị user_id và Count_Order. Chỉ hiện những người dùng có từ 2 đơn hàng trở lên.
select user_id, count(user_id) as 'Count_order'
from Orders
group by user_id
having count(user_id) >= 2;

-- 3.15: Lấy thông tin các đơn hàng gồm: (order_id, order_date, total_price) có total_price lớn hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order.
select t1.order_id, t2.order_date, sum(t1.quantity * t1.unit_price) as total_price
from Order_detail t1
left join Orders t2 on t2.order_id = t1.order_id
group by t1.order_id
having sum(t1.quantity * t1.unit_price) > (select avg(quantity * unit_price) from Order_detail);

-- 3.16: Hiển thị user_name và user_phone ủa những người dùng đã từng mua sản phẩm có product_name là “Giày sneaker”.
select t1.user_name, t1.user_phone, t4.product_name
from User t1
left join Orders t2 on t2.user_id = t1.user_id
left join Order_detail t3 on t3.order_id = t2.order_id
left join Product t4 on t4.product_id = t3.product_id
where t4.product_name = 'Giày sneaker';

-- 3.17:  Hiển thị thông tin tổng hợp gồm: order_id, user_name, product_name, quantity và unit_price.
select t2.order_id, t1.user_name, t4.product_name, t3.quantity, t3.unit_price
from User t1
left join Orders t2 on t2.user_id = t1.user_id
left join Order_detail t3 on t3.order_id = t2.order_id
left join Product t4 on t4.product_id = t3.product_id