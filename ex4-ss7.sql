/*
	Do NOT IN khi so sánh với NULL thì sẽ trả về giá trị là UNKNOWN nên kết quả nó không được xác định 
    => Được coi là false trong mệnh đề where
    Kết quả: Vì toàn bộ điều kiện bị coi là FALSE hoặc UNKNOWN, câu lệnh của bạn không trả về bất kỳ dòng nào, 
    mặc dù về mặt logic con người, bạn chỉ muốn loại bỏ các id cụ thể chứ không quan tâm đến NULL.
    
    -> giải pháp: Để "vá" lỗi này ngay tại nguồn, bạn cần lọc bỏ các giá trị NULL trong bảng Enrollments trước khi thực hiện so sánh.
*/
-- Cách 1: Dùng NOT IN và IS NOT NULL
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL 
);

-- Cách 2: Dùng NOT EXISTS
SELECT * FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);