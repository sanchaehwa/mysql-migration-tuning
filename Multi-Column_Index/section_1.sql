CREATE DATABASE lecture;
USE lecture;
/*
test1 테이블 생성
*/
CREATE TABLE test1 (
	seq INT PRIMARY KEY AUTO_INCREMENT,
    one_field BIGINT,
    two_field BIGINT,
    hash_email VARCHAR(500),
    INDEX idx_hash_email (hash_email), -- 해시 인덱스
    INDEX idx_col1_col2 (one_field, two_field) -- 복합 인덱스 
);

SELECT * FROM test1;

/*
복합 인덱스 
INDEX idx_col1_col2 (one_field, two_field)
INDEX idx_col1_col2 (one_field, two_field,Ehdltek)
*/

INSERT INTO test1 (one_field, two_field)
SELECT abc, se
FROM (
  WITH RECURSIVE my_cte AS (
    SELECT 1 AS n, CAST(1 AS DOUBLE) AS abc, CAST(2 AS DOUBLE) AS se
    UNION ALL
    SELECT n + 1, CAST(n + 1 AS DOUBLE), CAST(n + 2 AS DOUBLE)
    FROM my_cte
    WHERE n < 10000
  )
  SELECT abc, se FROM my_cte
) AS derived;

-- MySQL 기본 재귀 제한(최대값) 1000 -> 10000번 재귀하려면 늘려줘야함
SET @@cte_max_recursion_depth = 15000;

-- EXPLAIN
EXPLAIN SELECT hash_email, one_field, two_field FROM test1 WHERE two_field = 3; -- 여기서 Type ALl이 뜬건 Full Scan 이 들어갔다는 것