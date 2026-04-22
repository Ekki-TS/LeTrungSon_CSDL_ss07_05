SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM courses) AS Price_Difference -- Giá khóa học - khóa trung bình => 0 thì huề vốn dương / âm <=> đăt / rẻ hơn trung bình 
FROM courses;