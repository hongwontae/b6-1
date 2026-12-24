PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

INSERT INTO members (id, name, email)
VALUES
    (1, '김민수', 'minsu@example.com'),
    (2, '이준호', 'junho@example.com'),
    (3, '박지훈', 'jihun@example.com'),
    (4, '최서연', 'seoyeon@example.com'),
    (5, '정유진', 'yujin@example.com'),
    (6, '강현우', 'hyunwoo@example.com'),
    (7, '윤수빈', 'subin@example.com'),
    (8, '장민재', 'minjae@example.com'),
    (9, '임지우', 'jiwoo@example.com'),
    (10, '한도윤', 'doyun@example.com');


INSERT INTO products (id, name, price, stock)
VALUES
    (1, '키보드', 50000, 100),
    (2, '마우스', 30000, 150),
    (3, '모니터', 250000, 30),
    (4, '헤드셋', 80000, 50),
    (5, '스피커', 60000, 40),
    (6, '웹캠', 70000, 35),
    (7, 'USB 허브', 20000, 80),
    (8, '노트북', 1200000, 15),
    (9, '마우스패드', 10000, 200),
    (10, '마이크', 90000, 20);


INSERT INTO orders (id, member_id, status, ordered_at)
VALUES
    (1, 1, 'COMPLETED', '2026-12-01 10:00:00'),
    (2, 2, 'COMPLETED', '2026-12-02 11:00:00'),
    (3, 1, 'COMPLETED', '2026-12-03 12:00:00'),
    (4, 3, 'CANCELLED', '2026-12-04 13:00:00'),
    (5, 4, 'COMPLETED', '2026-12-05 14:00:00'),
    (6, 5, 'PENDING', '2026-12-06 15:00:00'),
    (7, 6, 'COMPLETED', '2026-12-07 16:00:00'),
    (8, 7, 'COMPLETED', '2026-12-08 17:00:00'),
    (9, 8, 'PENDING', '2026-12-09 18:00:00'),
    (10, 1, 'COMPLETED', '2026-12-10 19:00:00'),
    (11, 2, 'COMPLETED', '2026-12-11 20:00:00'),
    (12, 3, 'PENDING', '2026-12-12 21:00:00'); 


INSERT INTO order_items
    (id, order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 2, 50000),
    (2, 1, 2, 1, 30000),
    (3, 2, 3, 1, 250000),
    (4, 2, 4, 2, 80000),
    (5, 3, 5, 1, 60000),
    (6, 3, 2, 2, 30000),
    (7, 4, 6, 1, 70000),
    (8, 5, 7, 3, 20000),
    (9, 5, 9, 2, 10000),
    (10, 6, 8, 1, 1200000),
    (11, 7, 1, 1, 50000),
    (12, 7, 9, 2, 10000),
    (13, 8, 4, 1, 80000),
    (14, 8, 5, 2, 60000),
    (15, 9, 3, 1, 250000),
    (16, 10, 2, 3, 30000),
    (17, 10, 7, 2, 20000),
    (18, 11, 6, 1, 70000),
    (19, 11, 9, 2, 10000),
    (20, 12, 1, 1, 50000);

COMMIT;