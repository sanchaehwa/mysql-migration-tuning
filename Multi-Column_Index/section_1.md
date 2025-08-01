```sql
CREATE TABLE test1 (
	seq INT PRIMARY KEY AUTO_INCREMENT,
    one_field BIGINT,
    two_field BIGINT,
    hash_email VARCHAR(500),
    INDEX idx_hash_email (hash_email), -- 해시 인덱스 
    INDEX idx_col1_col2 (one_field, two_field) -- 복합 인덱스 
);

```

이런 복합 인덱스가 있다 하면, 

```sql
INDEX idx_col1_col2 (one_field, two_field)
```

B-Tree 구조로 만들어지고, one_field 기준으로 정렬하고, 같은 one_field 값안에서만 two_field를 정렬한다. 즉, one_field 값들에 대해서 먼저 정렬하여 B-tree 구조를 만드는데, one_field에 동일한 값이 있다면 two_field를 기준으로 정렬한다.

따라서, one_field, two_fiel 순서로 동작하도록 서비스 로직을 작성하거나 쿼리를 구성해야한다. 만약, two_field를 먼저 처리하는 쿼리를 작성한다면, 인덱스를 탈 수 없어 성능이 저하된다.

```sql
CREATE TABLE test1(
		seq INT PRIMARY KEY AUTO_INCREMENT,
    one_field BIGINT,
    two_field BIGINT,
    hash_email VARCHAR(500),
    INDEX idx_hash_email (hash_email), -- 해시 인덱스
    
    -- 복합 인덱스
    INDEX idx_col1_col2 (one_field, two_field), 
    INDEX idx_col1_col2 (one_field, two_field, three_field),
    INDEX idx_col1_col2 (one_field, two_field, three_field, four_field)
);
```

일반적인 상황에서는 문제가 되지 않지만, Index Dive와 같은 경우에서는 오버헤드가 생기므로 주의해야함.

**무조건적으로 인덱스를 늘리기보다는 쿼리 최적화를 진행하며 설계해야함.**

### Multiple Column Index를 설정한 테이블에 대해서 SELECT 쿼리를 호출

```sql

INSERT INTO test1 (one_field, two_field)
WITH RECURSIVE my_cte AS ( -- 재귀를 돌면서 () 내에 있는 SELECT 쿼리를 실행
    SELECT 1 AS n, CAST(1 AS DOUBLE) AS abc, CAST(2 AS DOUBLE) AS se
    UNION ALL
    SELECT n + 1, CAST(n + 1 AS DOUBLE), CAST(n + 2 AS DOUBLE)
    FROM my_cte
    WHERE n < 10000
)
SELECT abc, se FROM my_cte;
```