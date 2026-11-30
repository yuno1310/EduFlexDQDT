-- Run with psql against the migrated EduFlex database. Safe to rerun.
BEGIN;
SELECT pg_advisory_xact_lock(hashtext('eduflex-demo-catalog-v1'));
CREATE TEMP TABLE units (
  course_title text, price bigint, unit integer, topic text, explanation text, exercise text
) ON COMMIT DROP;
INSERT INTO units VALUES
('Java cho Android',0,1,'Interface','Interface mô tả các thao tác mà một lớp cam kết cung cấp.','Định nghĩa CourseSource với phương thức load, rồi viết hai lớp triển khai.'),
('Java cho Android',0,2,'ArrayList','ArrayList lưu các phần tử theo thứ tự và cho phép truy cập bằng chỉ số.','Tạo danh sách tên bài học, thêm một bài rồi in bài ở vị trí đầu tiên.'),
('Java cho Android',0,3,'Exception','Exception biểu diễn tình huống bất thường mà chương trình có thể xử lý.','Thử đọc chuỗi thành số và xử lý trường hợp người dùng nhập chữ.'),
('Thiết kế giao diện Android',0,1,'ConstraintLayout','ConstraintLayout định vị các view theo quan hệ với nhau hoặc với view cha.','Căn một nút dưới ô nhập và giữ khoảng cách khi xoay màn hình.'),
('Thiết kế giao diện Android',0,2,'RecyclerView','RecyclerView tái sử dụng các view khi hiển thị một danh sách cuộn.','Tạo adapter cho 100 tên khóa học rồi cuộn danh sách.'),
('Thiết kế giao diện Android',0,3,'Content description','Nhãn mô tả giúp trình đọc màn hình giải thích chức năng của nút biểu tượng.','Gắn nhãn cho nút tìm kiếm rồi thử điều hướng bằng TalkBack.'),
('SQL qua ví dụ',0,1,'WHERE','WHERE lọc từng dòng trước khi nhóm dữ liệu.','Lọc các khóa học có giá bằng 0 từ bảng courses.'),
('SQL qua ví dụ',0,2,'JOIN','JOIN ghép các dòng từ hai nguồn theo một điều kiện liên kết.','Ghép bảng lesson với courses để hiện tên khóa học của từng bài.'),
('SQL qua ví dụ',0,3,'GROUP BY','GROUP BY gom các dòng cùng giá trị khóa để tính kết quả tổng hợp.','Đếm số bài học của từng khóa bằng COUNT và GROUP BY.'),
('Git trong dự án nhóm',0,1,'Commit','Commit ghi lại ảnh chụp các thay đổi đã đưa vào staging.','Chỉnh README, xem git diff rồi tạo một commit có thông điệp rõ ràng.'),
('Git trong dự án nhóm',0,2,'Branch','Branch là tham chiếu có thể dịch chuyển khi thêm commit mới.','Tạo nhánh cho một tính năng và kiểm tra nhánh hiện tại.'),
('Git trong dự án nhóm',0,3,'Merge','Merge kết hợp lịch sử phát triển của các nhánh.','Gộp nhánh tính năng vào nhánh làm việc trong một repo thực hành.'),
('Spring Boot thực hành',149000,1,'Controller','Controller ánh xạ yêu cầu HTTP tới phương thức xử lý.','Viết một endpoint trả về danh sách khóa học dạng JSON.'),
('Spring Boot thực hành',149000,2,'Service','Service tập trung các quy tắc nghiệp vụ của ứng dụng.','Tách quy tắc ghi danh vào lớp dịch vụ rồi gọi từ controller.'),
('Spring Boot thực hành',149000,3,'Repository','Repository đóng gói thao tác truy cập dữ liệu.','Tạo phương thức tìm khóa học theo mã và xử lý kết quả trống.'),
('PostgreSQL nâng cao',199000,1,'Index','Index cung cấp đường truy cập giúp tìm kiếm dữ liệu hiệu quả hơn.','So sánh kế hoạch truy vấn trước và sau khi tạo chỉ mục cho email.'),
('PostgreSQL nâng cao',199000,2,'Transaction','Transaction nhóm các thao tác để chúng cùng được xác nhận hoặc hoàn tác.','Ghi danh và cập nhật số dư trong cùng một transaction thử nghiệm.'),
('PostgreSQL nâng cao',199000,3,'Foreign key','Foreign key ràng buộc giá trị tham chiếu phải tồn tại trong bảng đích.','Thử thêm bài học với mã khóa học không tồn tại và quan sát lỗi.'),
('Docker cho lập trình viên',99000,1,'Image','Image đóng gói các lớp hệ thống tệp và cấu hình để chạy ứng dụng.','Build một image từ Dockerfile và kiểm tra kích thước.'),
('Docker cho lập trình viên',99000,2,'Volume','Volume lưu dữ liệu độc lập với vòng đời của container.','Ghi một tệp vào volume rồi đọc lại từ container mới.'),
('Docker cho lập trình viên',99000,3,'Network','Network cho phép các container liên lạc với nhau qua tên dịch vụ.','Gọi endpoint của một dịch vụ khác trên cùng mạng Compose.'),
('Quan sát hệ thống với Grafana',129000,1,'Counter','Counter tích lũy số sự kiện và có thể trở về đầu khi tiến trình khởi động lại.','Tính tốc độ xử lý yêu cầu trong năm phút bằng rate.'),
('Quan sát hệ thống với Grafana',129000,2,'Gauge','Gauge đo một đại lượng có thể tăng hoặc giảm tại thời điểm lấy mẫu.','Vẽ biểu đồ số kết nối đang hoạt động trong một giờ.'),
('Quan sát hệ thống với Grafana',129000,3,'Histogram','Histogram đếm các quan sát theo các ngưỡng để mô tả phân bố.','So sánh độ trễ p50 và p95 từ các bucket thời gian phản hồi.'),
('RabbitMQ cho tác vụ nền',159000,1,'Exchange','Exchange nhận thông điệp rồi định tuyến tới queue theo binding.','Tạo direct exchange và liên kết queue bằng routing key.'),
('RabbitMQ cho tác vụ nền',159000,2,'Acknowledgement','Acknowledgement xác nhận consumer đã xử lý xong một lần giao thông điệp.','So sánh số bản tin chờ và chưa xác nhận khi consumer xử lý chậm.'),
('RabbitMQ cho tác vụ nền',159000,3,'Prefetch','Prefetch giới hạn số thông điệp chưa xác nhận được giao trước cho consumer.','So sánh mức sử dụng bộ nhớ ở hai giá trị prefetch.'),
('Kiểm thử phần mềm',0,1,'Unit test','Unit test kiểm tra hành vi của một đơn vị mã trong điều kiện được kiểm soát.','Viết ba trường hợp tính giá cho số lượng âm, bằng 0 và dương.'),
('Kiểm thử phần mềm',0,2,'Integration test','Integration test kiểm tra nhiều thành phần thực sự phối hợp với nhau.','Chạy repository với PostgreSQL tạm để kiểm tra ràng buộc khóa ngoại.'),
('Kiểm thử phần mềm',0,3,'Regression test','Regression test phát hiện hành vi đã sửa hoặc đã đúng bị hỏng trở lại.','Biến một lỗi tính điểm đã gặp thành trường hợp kiểm thử lặp lại.'),
('Python xử lý dữ liệu',0,1,'Dictionary','Dictionary ánh xạ khóa tới giá trị để tra cứu trực tiếp.','Đếm số lượt học theo mã khóa bằng một dictionary.'),
('Python xử lý dữ liệu',0,2,'Generator','Generator sinh từng giá trị khi cần và giữ trạng thái giữa các lần gọi.','Viết hàm yield trả từng dòng hợp lệ của tệp nhật ký.'),
('Python xử lý dữ liệu',0,3,'Context manager','Context manager quản lý việc vào và rời phạm vi thao tác với tài nguyên.','Mở tệp bằng with và kiểm tra tệp đã đóng sau khối lệnh.'),
('Thiết kế REST API',119000,1,'Pagination','Pagination chia kết quả lớn thành nhiều trang nhỏ.','Thiết kế tham số giới hạn và con trỏ cho danh mục khóa học.'),
('Thiết kế REST API',119000,2,'Idempotency','Idempotency giúp việc lặp lại cùng yêu cầu cho cùng hiệu ứng mong muốn.','Mô tả cách dùng khóa duy nhất để tránh ghi hai giao dịch khi retry.'),
('Thiết kế REST API',119000,3,'Validation','Validation kiểm tra dữ liệu đầu vào theo các điều kiện của API.','Đặt ràng buộc cho email, tiêu đề trống và mức giá âm.');

CREATE TEMP VIEW catalog_units AS SELECT *,
  md5('eduflex-demo/course/' || course_title)::uuid AS cid,
  md5('eduflex-demo/lesson/' || course_title || '/' || unit)::uuid AS lid,
  md5('eduflex-demo/quiz/' || course_title)::uuid AS qid
FROM units;

INSERT INTO courses(course_id,title,price,description,learning_model,status)
SELECT cid,course_title,price,'Thực hành ' || string_agg(topic, ', ' ORDER BY unit) || ' và làm bài kiểm tra cuối khóa.', 'self-paced','active'
FROM catalog_units GROUP BY cid,course_title,price ON CONFLICT (course_id) DO NOTHING;

INSERT INTO lesson(lesson_id,course_id,title,content_type,content)
SELECT lid,cid,unit || '. ' || topic,'text',explanation || E'\n\nBài thực hành: ' || exercise FROM catalog_units
ON CONFLICT (lesson_id) DO NOTHING;
INSERT INTO lesson(lesson_id,course_id,title,content_type,parent_lesson_id)
SELECT qid,cid,'4. Ôn tập: ' || course_title,'quiz',lid FROM catalog_units WHERE unit=3
ON CONFLICT (lesson_id) DO NOTHING;

INSERT INTO questions(lesson_id,question_text,points,question_type)
SELECT qid,'Mô tả nào đúng về ' || topic || '?',10,'MULTIPLE_CHOICE' FROM catalog_units
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE lesson_id=qid AND question_text='Mô tả nào đúng về ' || topic || '?');

INSERT INTO question_options(question_id,option_text,is_correct)
SELECT q.question_id, choice.explanation, choice.unit=u.unit
FROM catalog_units u JOIN questions q ON q.lesson_id=u.qid AND q.question_text='Mô tả nào đúng về ' || u.topic || '?'
JOIN catalog_units choice ON choice.cid=u.cid
WHERE NOT EXISTS (SELECT 1 FROM question_options o WHERE o.question_id=q.question_id AND o.option_text=choice.explanation)
ORDER BY q.question_id, md5(u.topic || choice.topic);
DROP VIEW catalog_units;
COMMIT;
