# 온라인 쇼핑몰 데이터베이스 설계 및 SQL 실습

## 1. 프로젝트 소개

- 분야: AI/SW 기초
- 구분: 데이터베이스와 백엔드
- 미션: 정보를 깔끔하게 정리하는 디지털 서랍장 만들기
- 주제: 온라인 쇼핑몰 데이터베이스

온라인 쇼핑몰을 주제로 관계형 데이터베이스를 설계하고, SQL을 활용하여 데이터를 저장, 조회, 수정 및 삭제하는 프로젝트이다.

회원, 상품, 주문, 주문 상세 정보를 각각의 테이블로 분리하고, PK와 FK를 활용하여 테이블 간의 관계를 구성하였다.

백엔드 프레임워크와 ORM을 사용하지 않고 데이터 모델링, 스키마 생성, 샘플 데이터 입력, SQL 쿼리 작성 및 실행 결과 검증까지 직접 진행하였다.

## 2. 개발 환경

| 항목 | 내용 |
|---|---|
| 운영체제 | macOS |
| 데이터베이스 | SQLite |
| SQL 실행 도구 | SQLite CLI |
| 코드 편집기 | Visual Studio Code |
| 사용 언어 | SQL |
| 데이터베이스 파일 | shopping.db |

## 3. 프로젝트 구조

```text
B6-1/
├── images/
│   ├── 외래_키_검증.png
│   ├── ERD.png
│   └── INDEX.png
├── memo/
│   ├── 1_sqlite_db_생성.txt
│   ├── 2_데이터_모델링.txt
│   ├── 3_스키마_생성.txt
│   ├── 4_샘플_데이터_입력.txt
│   ├── 5_1_핵심_SQL_쿼리_15개_작성.txt
│   ├── 5_2_핵심_SQL_쿼리_15개_작성.txt
│   ├── 5_3_핵심_SQL_쿼리_15개_작성.txt
│   ├── 5_4_핵심_SQL_쿼리_15개_작성.txt
│   ├── 5_5_핵심_SQL_쿼리_15개_작성.txt
│   ├── 5_6_핵심_SQL_쿼리_15개_작성.txt
│   ├── 6_실행_결과_기록_및_제출.txt
│   └── 6_외래키_동작_검증.txt
├── results/
│   └── query_results.txt
├── 01_schema.sql
├── 02_seed.sql
├── 03_queries.sql
├── README.md
└── shopping.db
```

| 파일 및 디렉터리 | 설명 |
|---|---|
| [01_schema.sql](./01_schema.sql) | 테이블 생성 및 제약조건 정의 |
| [02_seed.sql](./02_seed.sql) | 샘플 데이터 입력 |
| [03_queries.sql](./03_queries.sql) | 핵심 SQL 쿼리 15개 |
| shopping.db | SQLite 데이터베이스 파일 |
| [images/](./images/) | ERD 및 검증 이미지 |
| [memo/](./memo/) | 단계별 학습 과정 및 개념 정리 |
| [results/](./results/) | SQL 실행 결과 기록 |

## 4. 데이터베이스 설계

### 4.1 ERD (Entity Relationship Diagram)

![온라인 쇼핑몰 ERD](./images/ERD.png)

### 4.2 테이블 구성

총 4개의 테이블을 설계하였다.

| 테이블 | 역할 | 초기 데이터 수 |
|---|---|---:|
| members | 회원 정보 관리 | 10 |
| products | 상품 가격 및 재고 관리 | 10 |
| orders | 회원의 주문 정보 관리 | 12 |
| order_items | 주문별 상품 및 구매 정보 관리 | 20 |
| 합계 | | 52 |

### 4.3 테이블 간 관계

| 부모 테이블 | 자식 테이블 | 관계 | 외래 키 |
|---|---|---|---|
| members | orders | 1:N | member_id |
| orders | order_items | 1:N | order_id |
| products | order_items | 1:N | product_id |

총 3개의 1:N 관계를 구성하였다.

- 한 명의 회원은 여러 주문을 생성할 수 있다.
- 하나의 주문에는 여러 주문 상세 데이터가 포함될 수 있다.
- 하나의 상품은 여러 주문 상세 데이터에서 참조될 수 있다.

orders와 products 사이의 N:M 관계는 order_items라는 중간 테이블을 사용하여 두 개의 1:N 관계로 구성하였다.

### 4.4 설계 시 고려 사항

- 회원, 상품, 주문 정보를 분리하여 데이터의 중복 저장을 최소화하였다.
- PRIMARY KEY를 통해 각 행을 고유하게 식별하도록 설계하였다.
- FOREIGN KEY를 통해 테이블 간의 참조 무결성을 유지하도록 하였다.
- 상품의 현재 가격(products.price)과 주문 당시 가격(order_items.unit_price)을 분리하였다.
- 상품 가격이 변경되더라도 과거 주문의 구매 금액에는 영향을 주지 않도록 설계하였다.
- 주문 상태를 PENDING, COMPLETED, CANCELLED로 제한하였다.

## 5. 데이터 무결성 및 제약조건

데이터의 일관성과 정확성을 유지하기 위해 다음 제약조건을 적용하였다.

| 제약조건 | 역할 | 적용 예시 |
|---|---|---|
| PRIMARY KEY | 각 행을 고유하게 식별 | 모든 테이블의 id |
| FOREIGN KEY | 테이블 간 참조 무결성 유지 | orders.member_id |
| NOT NULL | NULL 값 입력 방지 | members.name |
| UNIQUE | 중복 값 입력 방지 | members.email |
| CHECK | 특정 조건을 만족하는 값만 허용 | products.price >= 0 |
| DEFAULT | 값을 생략했을 때 기본값 적용 | orders.status |

### 5.1 외래 키 활성화

SQLite에서 외래 키 제약조건이 동작하도록 다음 명령어를 사용하였다.

```sql
-- SQLite 전용 문법
PRAGMA foreign_keys = ON;
```

외래 키 활성화는 데이터베이스 연결 단위로 적용된다.

### 5.2 외래 키 동작 검증

존재하지 않는 부모 테이블의 데이터를 참조하는 INSERT를 시도하여 외래 키 제약조건이 정상적으로 동작하는지 검증하였다.

```text
FOREIGN KEY constraint failed
```

외래 키 제약조건에 의해 잘못된 참조를 가진 데이터의 입력이 차단되는 것을 확인하였다.

![외래 키 동작 검증](./images/외래_키_검증.png)

상세 검증 과정은 [외래 키 동작 검증 기록](./memo/6_외래키_동작_검증.txt)에 정리하였다.

## 6. 샘플 데이터 구성

각 테이블에 최소 10행 이상의 샘플 데이터를 입력하였다.

다양한 SQL 쿼리의 동작을 확인할 수 있도록 다음과 같은 데이터를 구성하였다.

- 주문 기록이 없는 회원
- 여러 번 주문한 회원
- 하나의 주문에 여러 상품이 포함된 경우
- 여러 주문에 동일한 상품이 포함된 경우
- 완료, 대기, 취소 상태의 주문
- 다양한 가격과 재고를 가진 상품

외래 키 제약조건을 만족하기 위해 부모 테이블부터 순서대로 데이터를 입력하였다.

```text
members, products
        ↓
      orders
        ↓
    order_items
```

샘플 데이터 입력 과정에서는 트랜잭션을 사용하였다.

```sql
BEGIN TRANSACTION;

-- 샘플 데이터 INSERT

COMMIT;
```

## 7. 핵심 SQL 쿼리 15개

기본 조회, 조인, 집계, 서브쿼리, 데이터 수정 및 삭제, 인덱스를 포함하여 총 15개의 핵심 SQL 쿼리를 작성하였다.

### 7.1 쿼리 구성

| 번호 | 구분 | 쿼리 목적 | 주요 문법 |
|---:|---|---|---|
| 01 | 기본 조회 | 전체 상품 조회 | SELECT |
| 02 | 기본 조회 | 50,000원 이상 상품 조회 | WHERE |
| 03 | 기본 조회 | 가격 내림차순 상품 조회 | ORDER BY |
| 04 | 기본 조회 | 가격 상위 5개 상품 조회 | LIMIT |
| 05 | 조인 | 회원 이름 및 주문 정보 조회 | INNER JOIN |
| 06 | 조인 | 주문 상세별 상품 및 구매 금액 조회 | INNER JOIN |
| 07 | 조인 | 주문 여부와 관계없이 모든 회원 조회 | LEFT JOIN |
| 08 | 조인 | 4개 테이블을 연결하여 주문 정보 조회 | INNER JOIN |
| 09 | 집계 | 회원별 주문 횟수 조회 | COUNT, GROUP BY |
| 10 | 집계 | 완료 주문 기준 상품별 총 판매 수량 조회 | SUM, GROUP BY |
| 11 | 집계 | 완료 주문 기준 상품별 평균 주문 수량 조회 | AVG, GROUP BY |
| 12 | 서브쿼리 | 평균 가격보다 비싼 상품 조회 | Subquery, AVG |
| 13 | 수정 | 키보드 가격 변경 | UPDATE |
| 14 | 삭제 | 주문 상세 데이터 삭제 | DELETE |
| 15 | 인덱스 | 상품 이름 검색용 인덱스 생성 | CREATE INDEX |

### 7.2 대표 쿼리 — 회원별 주문 횟수

```sql
SELECT
    m.id,
    m.name,
    COUNT(o.id) AS order_count
FROM members AS m
LEFT JOIN orders AS o
    ON m.id = o.member_id
GROUP BY m.id, m.name
ORDER BY order_count DESC, m.id;
```

LEFT JOIN을 사용하여 주문 기록이 없는 회원도 조회 결과에 포함하였다.

COUNT(o.id)를 사용하여 주문 기록이 없는 회원의 주문 횟수가 0으로 집계되도록 하였다.

실행 결과:

| 회원 | 주문 횟수 |
|---|---:|
| 김민수 | 3 |
| 이준호 | 2 |
| 박지훈 | 2 |
| 최서연 | 1 |
| 정유진 | 1 |
| 강현우 | 1 |
| 윤수빈 | 1 |
| 장민재 | 1 |
| 임지우 | 0 |
| 한도윤 | 0 |

### 7.3 대표 쿼리 — 상품별 총 판매 수량

```sql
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
```

상품, 주문 상세, 주문 테이블을 연결하고 완료된 주문만 대상으로 판매 수량을 집계하였다.

실행 결과:

| 상품 | 총 판매 수량 |
|---|---:|
| 마우스 | 6 |
| 마우스패드 | 6 |
| USB 허브 | 5 |
| 키보드 | 3 |
| 헤드셋 | 3 |
| 스피커 | 3 |
| 모니터 | 1 |
| 웹캠 | 1 |

### 7.4 대표 쿼리 — 서브쿼리

```sql
SELECT
    id,
    name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);
```

서브쿼리에서 전체 상품의 평균 가격을 계산하고, 메인 쿼리에서 해당 평균 가격보다 비싼 상품을 조회하였다.

실행 결과:

| id | name | price |
|---:|---|---:|
| 3 | 모니터 | 250000 |
| 8 | 노트북 | 1200000 |

### 7.5 데이터 수정 및 삭제

UPDATE를 사용하여 키보드의 가격을 변경하였다.

```sql
UPDATE products
SET price = 55000
WHERE id = 1;
```

변경 결과:

| 상품 | 변경 전 | 변경 후 |
|---|---:|---:|
| 키보드 | 50000 | 55000 |

DELETE를 사용하여 주문 상세 ID가 15인 데이터를 삭제하였다.

```sql
DELETE FROM order_items
WHERE id = 15;
```

삭제 결과는 COUNT를 사용하여 확인하였다.

```sql
SELECT COUNT(*) AS remaining_count
FROM order_items
WHERE id = 15;
```

```text
remaining_count
---------------
0
```

해당 행이 정상적으로 삭제된 것을 확인하였다.

전체 15개 쿼리의 실행 결과는 [query_results.txt](./results/query_results.txt)에 기록하였다.

## 8. 인덱스 적용 및 실행 계획 확인

### 8.1 인덱스 생성

상품 이름을 기준으로 검색할 때 조회 효율을 높이기 위해 인덱스를 생성하였다.

```sql
CREATE INDEX IF NOT EXISTS idx_products_name
ON products(name);
```

SQLite는 B-Tree 기반의 인덱스를 사용하여 조건에 해당하는 데이터를 효율적으로 탐색할 수 있다.

### 8.2 인덱스 생성 확인

```sql
-- SQLite 전용 문법
PRAGMA index_list(products);
```

실행 결과:

```text
seq  name               unique  origin  partial
---  -----------------  ------  ------  -------
0    idx_products_name  0       c       0
```

### 8.3 실행 계획 확인

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM products
WHERE name = '키보드';
```

실행 결과:

```text
QUERY PLAN
`--SEARCH products USING INDEX idx_products_name (name=?)
```

SQLite가 상품 이름을 검색할 때 생성한 인덱스를 사용하는 것을 확인하였다.

![인덱스 및 실행 계획 검증](./images/INDEX.png)

인덱스는 검색 효율을 높일 수 있지만 별도의 저장 공간을 사용하며, INSERT, UPDATE, DELETE 과정에서 인덱스를 유지하기 위한 추가 비용이 발생할 수 있다는 점도 학습하였다.

## 9. 실행 방법

### 9.1 SQLite 설치 확인

```bash
sqlite3 --version
```

### 9.2 기존 데이터베이스 접속

프로젝트 디렉터리에서 다음 명령어를 실행한다.

```bash
sqlite3 shopping.db
```

SQLite CLI에서 출력 형식과 외래 키 제약조건을 설정한다.

```sql
.headers on
.mode column

PRAGMA foreign_keys = ON;
```

### 9.3 새로운 데이터베이스에서 실습 재현

기존 데이터베이스를 변경하지 않고 실습을 재현하기 위해 새로운 데이터베이스 파일을 생성한다.

```bash
sqlite3 shopping_test.db
```

SQLite CLI에서 다음 순서대로 실행한다.

```sql
.headers on
.mode column

.read 01_schema.sql
.read 02_seed.sql
.read 03_queries.sql
```

실행 순서:

1. 테이블 및 제약조건 생성
2. 샘플 데이터 입력
3. 핵심 SQL 쿼리 실행
4. 데이터 수정 및 삭제
5. 인덱스 생성 및 실행 계획 확인

### 9.4 실행 결과를 텍스트 파일로 저장

아직 생성되지 않은 별도의 데이터베이스 파일을 대상으로 다음 명령어를 실행하면 SQL과 실행 결과를 텍스트 파일로 저장할 수 있다.

```bash
sqlite3 shopping_verify.db <<'SQL' > results/verification_results.txt 2>&1
.bail on
.headers on
.mode column
.echo on
.read 01_schema.sql
.read 02_seed.sql
.read 03_queries.sql
SQL
```

### 9.5 주의 사항

- 기존 shopping.db에 스키마 생성 스크립트를 다시 실행하면 테이블 중복 오류가 발생할 수 있다.
- 샘플 데이터를 중복 입력하면 PRIMARY KEY 또는 UNIQUE 제약조건 오류가 발생할 수 있다.
- 03_queries.sql에는 UPDATE와 DELETE가 포함되어 있어 실행 후 데이터 상태가 변경된다.
- 최초 실행 결과를 동일하게 재현하려면 새로운 데이터베이스 파일을 사용해야 한다.
- SQLite의 외래 키 제약조건은 연결마다 활성화해야 한다.

## 10. 과제 요구사항 충족 여부

| 요구사항 | 구현 내용 | 완료 여부 |
|---|---|---|
| 로컬 DB 환경 준비 | SQLite | 완료 |
| 최소 4개 테이블 | 4개 | 완료 |
| 각 테이블 PK 적용 | 4개 테이블 적용 | 완료 |
| 최소 2개의 1:N 관계 | 3개 관계 | 완료 |
| NOT NULL 적용 | 필수 컬럼 적용 | 완료 |
| UNIQUE 적용 | 회원 이메일 | 완료 |
| FK 동작 검증 | 외래 키 오류 확인 | 완료 |
| 테이블별 최소 10행 | 10 / 10 / 12 / 20행 입력 | 완료 |
| 기본 조회 4개 이상 | 4개 | 완료 |
| JOIN 4개 이상 | 4개 | 완료 |
| 집계 3개 이상 | 3개 | 완료 |
| 서브쿼리 1개 이상 | 1개 | 완료 |
| UPDATE 및 DELETE | 각 1개 | 완료 |
| 인덱스 1개 이상 | 1개 | 완료 |
| 핵심 쿼리 총 15개 | 15개 | 완료 |
| 쿼리별 설명 주석 | SQL 파일에 작성 | 완료 |
| 실행 결과 기록 | query_results.txt | 완료 |
| ERD 작성 | ERD.png | 완료 |
| 백엔드 프레임워크 미사용 | SQL 기반 실습 | 완료 |

## 11. 학습 내용 및 회고

이번 프로젝트를 통해 관계형 데이터베이스는 단순히 데이터를 저장하는 공간이 아니라, 테이블 간의 관계와 제약조건을 통해 데이터를 체계적으로 관리하는 시스템이라는 점을 이해하였다.

### 데이터 모델링

테이블을 역할에 따라 분리하고 PK와 FK를 사용하여 관계를 구성하는 방법을 학습하였다.

1:N 관계와 중간 테이블을 통한 N:M 관계의 표현 방법을 이해하였다.

### 데이터 무결성

PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, CHECK 등의 제약조건을 사용하여 잘못된 데이터가 입력되는 것을 방지하는 방법을 학습하였다.

특히 외래 키 오류를 직접 검증하면서 참조 무결성의 필요성을 이해하였다.

### SQL 및 데이터 처리

SELECT, INSERT, UPDATE, DELETE를 통해 CRUD를 실습하였다.

INNER JOIN과 LEFT JOIN의 차이를 이해하고, GROUP BY와 집계 함수를 활용하여 여러 행의 데이터를 집계하는 방법을 학습하였다.

서브쿼리를 통해 하나의 SQL 쿼리 내부에서 다른 쿼리의 결과를 활용하는 방법도 학습하였다.

### 인덱스 및 실행 계획

인덱스가 데이터를 효율적으로 탐색하기 위한 자료구조라는 점을 이해하였다.

EXPLAIN QUERY PLAN을 통해 SQLite가 쿼리를 어떤 방식으로 처리하는지 확인하고, 생성한 인덱스가 실제 조회에 사용되는 것을 검증하였다.

### 향후 학습 방향

이번 실습을 기반으로 백엔드 개발에서 데이터베이스를 연결하는 방법과 ORM이 SQL 및 테이블 관계를 어떻게 처리하는지 학습할 예정이다.

## 12. 참고 자료

- [SQLite 공식 문서](https://www.sqlite.org/docs.html)
- [SQLite SQL 문법](https://www.sqlite.org/lang.html)
- [SQLite Foreign Key](https://www.sqlite.org/foreignkeys.html)
- [SQLite Query Planner](https://www.sqlite.org/queryplanner.html)
- [SQLite EXPLAIN QUERY PLAN](https://www.sqlite.org/eqp.html)
- [SQLite PRAGMA](https://www.sqlite.org/pragma.html)