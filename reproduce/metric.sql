-- 분자와 분모에서 같은 날짜 구간을 빼야 한다.
SELECT '전체', 100.0 * SUM(cancelled) / SUM(bookings) FROM periods
UNION ALL
SELECT '이틀 제외', 100.0 * SUM(cancelled) / SUM(bookings)
FROM periods WHERE special = 0;
