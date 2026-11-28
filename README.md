# Session 02 — Exercise 04: giám sát log thời gian thực

## Thực hiện

Container `quickbite-db` từ bài 1 phải đang chạy. PostgreSQL mặc định tắt `log_connections`, nên bật ghi log trước:

```bash
bash enable-connection-logs.sh
```

Terminal 1:

```bash
docker logs -f quickbite-db
```

Terminal 2: khởi chạy lại user-service của bài 2 trên host (Java 21). Có thể dùng mã nguồn tại https://github.com/pgtrunghd/rikkei-docker-exercise-02 :

```bash
export DB_URL='jdbc:postgresql://localhost:5432/postgres?ApplicationName=user-service-exercise-04'
export DB_USERNAME=postgres
export DB_PASSWORD=12345678
export SERVER_PORT=8083
./gradlew bootRun
```

Hoặc chạy JAR đã build với cùng các biến môi trường. Khi ứng dụng đã lên:

```bash
curl --fail http://localhost:8083/health/db
```

## Kết quả kiểm tra thực tế

Đã mở `docker logs -f`, chạy JAR user-service trên host ở cổng 8083 và quan sát các dòng log mới:

```text
connection received: host=192.168.65.1 ...
connection authenticated: identity="postgres" method=scram-sha-256 ...
connection authorized: user=postgres database=postgres
```

API trả về `{"database":"postgres","username":"postgres","connected":1}`. Đây là kết nối từ host qua cổng ánh xạ, được tạo khi HikariCP khởi động pool.

- [Log PostgreSQL thực tế](homework/session_02/exercise_04/postgres.log)
- [Log user-service thực tế](homework/session_02/exercise_04/user-service.log)
- [Kết quả HTTP](homework/session_02/exercise_04/health-response.json)

Nhấn Ctrl+C để dừng theo dõi log; container vẫn hoạt động. Đã dừng phiên theo dõi sau khi kiểm tra.

## Ảnh nộp bài

Còn cần ảnh terminal đang stream log: `homework/session_02/exercise_04/postgres_logs.png`. Chạy `bash watch-logs.sh` để thấy các dòng tiếp nhận kết nối và chụp ảnh. Công cụ không truy cập được ứng dụng Terminal nên ảnh chưa được thêm.
