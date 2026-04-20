/*
-	Giải pháp kiến trúc: 
+ Dùng case when để viết if/else và cho phép tạo cột ảo Xep_Hang ngay trong select
-	Xử lý ngoại lệ:
+ Luồng xử lý dữ liệu null trong hệ thống một số khách hàng mới có total_order = null chưa phát sinh đơn hàng
+ Giá trị null trong SQL không thể so sánh trực tiếp với >, <, =

*/

select fullName as Tên_Khách_Hàng ,
case
	when total_order is null then 'Bạc'
	when total_order > 500 then 'Kim cương'
    when total_order >= 100 then 'Vàng'
    else 'Bạc'
    end as Xep_Hang
from users;

    