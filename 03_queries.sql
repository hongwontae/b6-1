-- 무결성 제약 조건 확인
PRAGMA foreign_keys = ON;

-- 기본 조회 4개
-- 전체 상품 정보를 조회한다.
SELECT *
FROM products;  

-- 가격이 50000원 이상인 상품을 조회한다.
SELECT *
FROM products
WHERE price >= 50000;

-- 상품을 가격이 높은 순서대로 조회한다.
SELECT *
FROM products
ORDER BY price DESC;

-- 가격이 가장 높은 상품 5개를 조회한다.
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;


-- 조인 4개
-- 주문한 회원의 이름과 주문 정보를 조회한다.
SELECT
    m.name,
    o.id AS order_id,
    o.status,
    o.ordered_at
FROM members AS m
INNER JOIN orders AS o
    ON m.id = o.member_id;

-- 주문 상세별 상품 이름, 수량, 구매 금액을 조회한다.
SELECT
    oi.order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS total_price
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.id;

-- 주문 여부와 관계없이 모든 회원과 주문 정보를 조회한다.
SELECT
    m.id,
    m.name,
    o.id AS order_id,
    o.status
FROM members AS m
LEFT JOIN orders AS o
    ON m.id = o.member_id;

-- 회원, 주문, 상품, 주문 상세 정보를 한 번에 조회한다.
-- o.member_id = m.id -> 누가 주문했는지 파악가능
-- o.id = oi.order_id -> 어떤 ID의 상품을 주문했는가, 몇 개를 주문했는가?, 구매 당시 단가는 얼마인가?
-- oi.product_id = p.id -> 상품의 이름까지 알 수 있게 됩니다.
SELECT
    o.id AS order_id,
    m.name AS member_name,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS total_price,
    o.status,
    o.ordered_at
FROM orders AS o
INNER JOIN members AS m
    ON o.member_id = m.id
INNER JOIN order_items AS oi
    ON o.id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.id
ORDER BY o.id, oi.id;


-- 집계 3개
-- 모든 회원의 주문 기록 횟수를 조회한다.
-- members는 orders와 1 : n 관계 -> members 같은 이름에 여러 다른 orders가 나올 수 있음 -> 그룹화 근거 충족
SELECT
    m.id,
    m.name,
    COUNT(o.id) AS order_count
FROM members AS m
LEFT JOIN orders AS o
    ON m.id = o.member_id
GROUP BY m.id, m.name
ORDER BY order_count DESC, m.id;

-- 완료된 주문을 기준으로 상품별 총 판매 수량을 조회한다.
-- 조인 이후 where
SELECT
    p.id,
    p.name,
    SUM(oi.quantity) AS total_quantity
FROM products AS p
INNER JOIN order_items AS oi
    ON p.id = oi.product_id
INNER JOIN orders AS o
    ON oi.order_id = o.id
WHERE o.status = 'COMPLETED'
GROUP BY p.id, p.name
ORDER BY total_quantity DESC, p.id;

-- 완료된 주문을 기준으로 상품별 평균 주문 수량을 조회한다.
SELECT
    p.id,
    p.name,
    AVG(oi.quantity) AS avg_quantity
FROM products AS p
INNER JOIN order_items AS oi
    ON p.id = oi.product_id
INNER JOIN orders AS o
    ON oi.order_id = o.id
WHERE o.status = 'COMPLETED'
GROUP BY p.id, p.name;


-- 서브쿼리 1개
-- 전체 상품의 평균 가격보다 비싼 상품을 조회한다.
SELECT
    id,
    name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- 데이터 수정 및 삭제 2개
-- 키보드 가격을 50000원에서 55000원으로 변경한다.
UPDATE products
SET price = 55000
WHERE id = 1;

-- 변경 결과 확인
SELECT *
FROM products
WHERE id = 1;

-- 대기 중인 주문 9번의 주문 상세 데이터를 삭제한다.
DELETE FROM order_items
WHERE id = 15;

-- 삭제 결과 확인 (0이면 삭제 완료)
SELECT COUNT(*) AS remaining_count
FROM order_items
WHERE id = 15;


-- 인덱스 1개
-- 상품 이름을 기준으로 검색할 때 조회 효율을 높이기 위해 인덱스를 생성한다.
CREATE INDEX IF NOT EXISTS idx_products_name
ON products(name);

-- SQLite 전용 문법: 인덱스 생성 확인
PRAGMA index_list(products);

-- SQLite 실행 계획 확인
EXPLAIN QUERY PLAN
SELECT *
FROM products
WHERE name = '키보드';