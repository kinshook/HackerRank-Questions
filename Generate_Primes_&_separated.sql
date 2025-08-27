DECLARE @MaxLim INT =1000;
WITH Numbers AS (
    SELECT 2 AS Number
    UNION ALL
    SELECT Number + 1
    FROM Numbers
    WHERE Number < @MaxLim
),
Primes AS (
    SELECT n.Number
    FROM Numbers n
    WHERE n.Number > 1
    AND NOT EXISTS (
        SELECT 1
        FROM Numbers m
        WHERE m.Number < n.Number AND n.Number % m.Number = 0
    )
)
SELECT STRING_AGG(CAST(Number AS VARCHAR), '&') AS PrimeNumbers
FROM Primes
OPTION (MAXRECURSION 0); --indefinitely causes recursion


/*WITH RECURSIVE Numbers AS (
    SELECT 2 AS L 
    UNION
    SELECT L + 1
    FROM Numbers
    WHERE L < 1000
)

SELECT GROUP_CONCAT(L SEPARATOR '&') AS PrimeNumbers
FROM Numbers
WHERE NOT EXISTS (
    SELECT 1
    FROM Numbers AS N2
    WHERE N2.L > 1 AND N2.L < Numbers.L AND Numbers.L % N2.L = 0
) AND L <= 1000;*/
