CREATE DATABASE IF NOT EXISTS galaxy_cinema
	DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_0900_ai_ci; 
USE galaxy_cinema;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS reserved_seat;
DROP TABLE IF EXISTS booking;
DROP TABLE IF EXISTS seat;
DROP TABLE IF EXISTS screening;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS room;
DROP TABLE IF EXISTS film;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE film (
film_id VARCHAR(10) PRIMARY KEY,
name 	VARCHAR(100) NOT NULL,
length_min 	INT NOT NULL,
genre VARCHAR(40) NOT NULL,
country VARCHAR(40) 
) ENGINE=InnoDB;

CREATE TABLE room (
room_id VARCHAR(10) PRIMARY KEY,
name 	VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE screening (
  screening_id VARCHAR(10) PRIMARY KEY,
  film_id      VARCHAR(10) NOT NULL,
  room_id      VARCHAR(10) NOT NULL,
  start_time   DATETIME NOT NULL,
  CONSTRAINT fk_screening_film FOREIGN KEY (film_id) REFERENCES film(film_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_screening_room FOREIGN KEY (room_id) REFERENCES room(room_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE customer (
  customer_id VARCHAR(10) PRIMARY KEY,
  name        VARCHAR(100) NOT NULL,
  phone       VARCHAR(30)
) ENGINE=InnoDB;

CREATE TABLE seat (
  seat_id   VARCHAR(10) PRIMARY KEY,
  room_id   VARCHAR(10) NOT NULL,
  row_label CHAR(1) NOT NULL,
  seat_number INT NOT NULL,
  x INT,
  y INT,
  CONSTRAINT fk_seat_room FOREIGN KEY (room_id) REFERENCES room(room_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE booking (
  booking_id   VARCHAR(10) PRIMARY KEY,
  customer_id  VARCHAR(10) NOT NULL,
  screening_id VARCHAR(10) NOT NULL,
  booking_time DATETIME NULL,
  total        DECIMAL(10,2) NULL,
  CONSTRAINT fk_booking_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_booking_screening FOREIGN KEY (screening_id) REFERENCES screening(screening_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE reserved_seat (
  rs_id      VARCHAR(10) PRIMARY KEY,
  booking_id VARCHAR(10) NOT NULL,
  seat_id    VARCHAR(10) NOT NULL,
  price      DECIMAL(10,2) NULL,
  CONSTRAINT fk_rs_booking FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_rs_seat FOREIGN KEY (seat_id) REFERENCES seat(seat_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT uq_booking_seat UNIQUE (booking_id, seat_id)
) ENGINE=InnoDB;

INSERT INTO film (film_id, name, length_min, genre, country) VALUES
('FM001','Movie A',120,'Comedy','VN'),
('FM002','Movie B',125,'Horror','AU'),
('FM003','Movie C',162,'Horror','JP');

INSERT INTO room (room_id, name) VALUES
('T001','Theater A'),
('T002','Theater B'),
('T003','Theater C');

INSERT INTO screening (screening_id, film_id, room_id, start_time) VALUES
('SC001','FM003','T002','2025-10-10 10:00:00'),
('SC002','FM002','T001','2025-10-11 08:00:00'),
('SC003','FM002','T001','2025-10-12 09:00:00'),
('SC004','FM001','T003','2025-10-13 18:00:00');

INSERT INTO seat (seat_id, room_id, row_label, seat_number, x, y) VALUES
('S001','T001','A',1,1,1),
('S002','T001','A',5,1,1),
('S003','T002','G',4,1,1),
('S004','T003','F',6,2,1),
('S005','T003','F',7,2,1);

INSERT INTO customer (customer_id, name, phone) VALUES
('C001','Leslie',NULL),
('C002','Noah',NULL),
('C003','Ivy',NULL),
('C004','Jayden',NULL),
('C005','Jonathan',NULL);

INSERT INTO booking (booking_id, customer_id, screening_id, booking_time, total) VALUES
('B001','C001','SC002',NULL,NULL),
('B002','C001','SC003',NULL,NULL),
('B003','C003','SC004',NULL,NULL),
('B004','C004','SC004',NULL,NULL);

INSERT INTO reserved_seat (rs_id, booking_id, seat_id, price) VALUES
('RS001','B001','S001',NULL),
('RS002','B002','S002',NULL),
('RS003','B003','S004',NULL),
('RS004','B003','S003',NULL),
('RS005','B004','S005',NULL);

