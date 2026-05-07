CREATE DATABASE Mini_Project;
USE Mini_Project;

-- 1. Bảng Users
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Bảng Posts
CREATE TABLE Posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 3. Bảng Comments
CREATE TABLE Comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT,
    user_id INT,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (post_id) REFERENCES Posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 4. Bảng Friends
CREATE TABLE Friends (
    user_id INT,
    friend_id INT,
    status VARCHAR(20),

    PRIMARY KEY (user_id, friend_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (friend_id) REFERENCES Users(user_id) ON DELETE CASCADE,

    CHECK (status IN ('pending', 'accepted')),
    CHECK (user_id != friend_id)
);

-- 5. Bảng Likes
CREATE TABLE Likes (
    user_id INT,
    post_id INT,
    PRIMARY KEY (user_id, post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id) ON DELETE CASCADE
);

INSERT INTO Users (username, password, email) VALUES
('alice', 'pass123', 'alice@gmail.com'),
('bob', 'pass123', 'bob@gmail.com'),
('charlie', 'pass123', 'charlie@gmail.com'),
('david', 'pass123', 'david@gmail.com'),
('emma', 'pass123', 'emma@gmail.com'),
('frank', 'pass123', 'frank@gmail.com'),
('grace', 'pass123', 'grace@gmail.com'),
('henry', 'pass123', 'henry@gmail.com'),
('isabella', 'pass123', 'isabella@gmail.com'),
('jack', 'pass123', 'jack@gmail.com'),
('kevin', 'pass123', 'kevin@gmail.com'),
('linda', 'pass123', 'linda@gmail.com'),
('mike', 'pass123', 'mike@gmail.com'),
('nancy', 'pass123', 'nancy@gmail.com'),
('oliver', 'pass123', 'oliver@gmail.com'),
('paul', 'pass123', 'paul@gmail.com'),
('queen', 'pass123', 'queen@gmail.com'),
('robert', 'pass123', 'robert@gmail.com'),
('sophia', 'pass123', 'sophia@gmail.com'),
('tom', 'pass123', 'tom@gmail.com');

INSERT INTO Posts (user_id, content) VALUES
(1, 'Hello everyone!'),
(2, 'Today is a beautiful day'),
(3, 'Learning SQL is fun'),
(4, 'Just finished my homework'),
(5, 'I love programming'),
(6, 'Watching movies tonight'),
(7, 'Going to the gym'),
(8, 'Playing football this weekend'),
(9, 'Enjoying coffee'),
(10, 'Listening to music'),
(11, 'Traveling to Da Nang'),
(12, 'Reading a new book'),
(13, 'Having dinner with friends'),
(14, 'Coding all night'),
(15, 'Trying new food'),
(16, 'Learning Java'),
(17, 'Database design practice'),
(18, 'Comment your favorite song'),
(19, 'Weekend vibes'),
(20, 'Good morning everyone');

INSERT INTO Comments (post_id, user_id, content) VALUES
(1, 2, 'Nice post!'),
(2, 3, 'I agree'),
(3, 4, 'SQL is awesome'),
(4, 5, 'Good job'),
(5, 6, 'Same here'),
(6, 7, 'Have fun'),
(7, 8, 'Great activity'),
(8, 9, 'Football is amazing'),
(9, 10, 'Coffee is life'),
(10, 11, 'What song?'),
(11, 12, 'Da Nang is beautiful'),
(12, 13, 'What book are you reading?'),
(13, 14, 'Sounds fun'),
(14, 15, 'Don’t forget to sleep'),
(15, 16, 'Food is happiness'),
(16, 17, 'Java is powerful'),
(17, 18, 'Keep practicing'),
(18, 19, 'I like pop music'),
(19, 20, 'Enjoy your weekend'),
(20, 1, 'Good morning!');

INSERT INTO Friends (user_id, friend_id, status) VALUES
(1, 2, 'accepted'),
(1, 3, 'accepted'),
(2, 4, 'pending'),
(3, 5, 'accepted'),
(4, 6, 'accepted'),
(5, 7, 'pending'),
(6, 8, 'accepted'),
(7, 9, 'accepted'),
(8, 10, 'pending'),
(9, 11, 'accepted'),
(10, 12, 'accepted'),
(11, 13, 'pending'),
(12, 14, 'accepted'),
(13, 15, 'accepted'),
(14, 16, 'pending'),
(15, 17, 'accepted'),
(16, 18, 'accepted'),
(17, 19, 'pending'),
(18, 20, 'accepted'),
(19, 1, 'accepted');

INSERT INTO Likes (user_id, post_id) VALUES
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6),
(6, 7),
(7, 8),
(8, 9),
(9, 10),
(10, 11),
(11, 12),
(12, 13),
(13, 14),
(14, 15),
(15, 16),
(16, 17),
(17, 18),
(18, 19),
(19, 20),
(20, 1);

-- Chức năng 1: Hiển thị Hồ sơ người dùng an toàn
create  or replace view view_user_info as
select user_id, username, email, created_at
from users;

select * from view_user_info;

-- Chức năng 2: Báo cáo Thống kê tương tác
create or replace view view_post_statistics as
select u.user_id, u.username, u.email, count(distinct p.post_id) as total_posts, count(distinct f.friend_id) as total_friends
from users u
left join posts p 
    on u.user_id = p.user_id
left join friends f 
    on u.user_id = f.user_id
    and f.status = 'accepted'
group by u.user_id, u.username, u.email;

select * from view_post_statistics;

-- Chức năng 3: Xử lý Đăng ký tài khoản
