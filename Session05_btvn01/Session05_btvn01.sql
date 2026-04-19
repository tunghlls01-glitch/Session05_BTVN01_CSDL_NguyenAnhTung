/*
Câu hỏi:
Bộ phận Marketing cần lấy danh sách các nhà hàng để chạy chương trình "Freeship Bữa Trưa". 
Yêu cầu hệ thống phải lọc ra các nhà hàng nằm ở 'Quận 1' HOẶC 'Quận 3', ĐỒNG THỜI nhà hàng đó phải có điểm đánh giá (rating) lớn hơn 4.0 sao.
Hiện trường giả: 
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0;
Nỗi đau: Marketing báo cáo rằng danh sách đang hiển thị cả những quán ở Quận 1 bị đánh giá rất tệ (rating 2.0 - 3.0), gây phẫn nộ cho khách hàng VIP.
Câu trả lời:
1. Phân tích nguyên nhân
- Theo em là do toán tử AND có độ Ưu tiên cao hơn OR, khiến sẽ chạy mỗi quân 3 có kiểm tra rating > 4.0 còn quận 1 thì không kiểm tra. 
Hướng giải quyết: Dùng dấu ngoặc nhóm điều kiện OR trước khi AND.
*/
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = ('Quận 1' OR district = 'Quận 3') AND rating > 4.0;