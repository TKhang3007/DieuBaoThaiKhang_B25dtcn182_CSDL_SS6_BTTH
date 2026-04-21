create database btth;
use btth;

-- Tạo bảng Danh mục bài viết
CREATE TABLE post_categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO post_categories (category_name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- Câu 1: Liệt kê danh sách các bài viết kèm theo tên danh mục của chúng.
-- Chỉ hiển thị những bài viết nào đã được phân loại vào một danh mục cụ thể.
select 
	p.post_id,
    p.title,
    p.content,
    pc.category_id,
    pc.category_name
from posts p
inner join post_categories pc
on p.cat_id = pc.category_id;

-- Câu 2: Hiển thị tất cả các bài viết có trong cơ sở dữ liệu. Với những bài viết chưa được gán danh mục, cột "Tên danh mục" phải hiển thị giá trị NULL.
select 
	p.post_id,
    p.title,
    p.content,
    pc.category_id,
    pc.category_name
from posts p
left join post_categories pc
on p.cat_id = pc.category_id;

-- Câu 3: Liệt kê tất cả các danh mục có trong hệ thống, kèm theo tiêu đề các bài viết thuộc danh mục đó (nếu có).
select 
	p.post_id,
    p.title,
    p.content,
    pc.category_id,
    pc.category_name
from posts p
right join post_categories pc
on p.cat_id = pc.category_id;