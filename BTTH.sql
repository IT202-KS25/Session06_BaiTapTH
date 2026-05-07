CREATE DATABASE HotelManagement_DB;
USE HotelManagement_DB;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(255) NOT NULL
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(255) NOT NULL,
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    hotel_id INT NOT NULL,
	total_price DECIMAL(12,2),
    status VARCHAR(50),

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users (user_name)
VALUES
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Thi D'),
('Hoang Van E');

INSERT INTO Hotels (hotel_name, star_rating)
VALUES
('Luxury Da Nang', 5),
('Ocean View Nha Trang', 4),
('Sunshine Hotel', 3),
('Royal Palace', 5);

INSERT INTO Bookings (user_id, hotel_id, total_price, status)
VALUES
-- USER 1 (VIP User)
(1, 1, 15000000, 'COMPLETED'),
(1, 1, 12000000, 'COMPLETED'),
(1, 4, 30000000, 'COMPLETED'),

-- USER 2
(2, 2, 5000000, 'COMPLETED'),
(2, 2, 2500000, 'CANCELLED'),
(2, 2, 4500000, 'COMPLETED'),

-- USER 3
(3, 3, 1000000, 'COMPLETED'),
(3, 3, 1200000, 'FAILED'),

-- USER 4 (Fraud User)
(4, 1, 0, 'CANCELLED'),
(4, 1, 0, 'CANCELLED'),
(4, 1, 0, 'CANCELLED'),
(4, 1, 0, 'CANCELLED'),
(4, 1, 0, 'CANCELLED'),
(4, 1, 0, 'CANCELLED'),
(4, 1, 0, 'PENDING'),
(4, 1, 0, 'PENDING'),
(4, 1, 0, 'PENDING'),
(4, 1, 0, 'PENDING'),

-- USER 5
(5, 4, -2000000, 'COMPLETED'),
(5, 4, 7000000, 'COMPLETED');


SELECT  u.user_name, h.star_rating, SUM(b.total_price) AS total_spent
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;