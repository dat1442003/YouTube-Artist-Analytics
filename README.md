# YouTube Artist Analytics

## Mô tả ngắn gọn

Một **pipeline dữ liệu end-to-end** để thu thập, xử lý, mô hình hóa và phân tích hiệu suất nghệ sĩ trên YouTube.  
Project được thiết kế theo chuẩn **Data Engineering** nhằm đảm bảo:

- Khả năng mở rộng
- Tính tái lập (reproducible)
- Sẵn sàng cho production

---

# Project at a Glance

| Component | Technology |
|-----------|------------|
| Data Ingestion | Python |
| API Source | YouTube Data API |
| Transformation | dbt |
| Orchestration | Docker Compose |
| Data Storage | Local files / Data Warehouse |
| Monitoring | Logging |

---

# Mục lục

- [Giới thiệu](#giới-thiệu)
- [Kiến trúc tổng quan](#kiến-trúc-tổng-quan)
- [Cấu trúc thư mục](#cấu-trúc-thư-mục)
- [Yêu cầu hệ thống](#yêu-cầu-hệ-thống)
- [Cài đặt nhanh](#cài-đặt-nhanh)
- [Chi tiết các bước vận hành](#chi-tiết-các-bước-vận-hành)
- [Mô tả pipeline ETL](#mô-tả-pipeline-etl)
- [dbt models và testing](#dbt-models-và-testing)
- [Docker và triển khai](#docker-và-triển-khai)
- [Logging và monitoring](#logging-và-monitoring)
- [Kiểm thử và chất lượng dữ liệu](#kiểm-thử-và-chất-lượng-dữ-liệu)
- [Troubleshooting](#troubleshooting-common-issues)
- [Roadmap](#roadmap)
- [License](#license)

---

# Giới thiệu

**YouTube Artist Analytics** là một hệ thống phân tích dữ liệu được xây dựng để đánh giá hiệu suất của các nghệ sĩ trên YouTube.

Mục tiêu chính của project:

- Thu thập dữ liệu từ YouTube Data API
- Chuẩn hóa và xử lý dữ liệu
- Xây dựng mô hình dữ liệu phục vụ phân tích
- Tạo các bảng phân tích cho báo cáo KPI

Một số metric phân tích tiêu biểu:

- Lượt xem theo thời gian
- Engagement trung bình
- Growth rate
- Channel retention
- Phân tích hiệu suất nội dung video

---

# Kiến trúc tổng quan

Pipeline được chia thành các tầng chính:

### Ingestion
Scripts Python sử dụng **YouTube Data API** để thu thập:

- Video metadata
- Video statistics
- Comments

### Staging
Dữ liệu thô được lưu dưới dạng:

- JSON
- CSV

Trong thư mục:
data/raw
Hoặc được push vào **staging schema**.

### Transformation

`dbt` được sử dụng để:

- Chuẩn hóa dữ liệu
- Tạo các bảng phân tích
- Áp dụng business logic

### Orchestration

Pipeline được quản lý bằng:

- Docker Compose
- DAG scripts để quản lý thứ tự chạy

### Observability

- Logging file
- Có thể tích hợp thêm:

  - Prometheus
  - Grafana
  - ELK Stack

---


---

# Yêu cầu hệ thống

Trước khi chạy project cần cài đặt:

- Docker (phiên bản mới)
- Docker Compose
- Python 3.10+
- dbt-core và adapter tương ứng
- YouTube Data API Key

---

# Cài đặt nhanh

## 1. Clone repository

```bash
git clone https://github.com/dat1442003/YouTube-Artist-Analytics.git
cd YouTube-Artist-Analytics
2. Tạo file môi trường
cp .env.example .env

Sau đó chỉnh sửa file .env và thêm:

YOUTUBE_API_KEY=your_api_key
3. Khởi động Docker
docker-compose up -d
4. Chạy crawler

Chạy trong container:

docker exec -it <crawler_container> python python_crawl/main.py

Hoặc chạy trực tiếp:

python python_crawl/main.py
5. Chạy dbt
cd dbt_youtube

dbt deps
dbt seed
dbt run
dbt test
```
## Biến môi trường quan trọng

| Variable | Description |
|----------|-------------|
| YOUTUBE_API_KEY | API key dùng để gọi YouTube Data API |
| DB_HOST | Database host |
| DB_USER | Database username |
| DB_PASSWORD | Database password |
| DB_NAME | Database name |

---

## Chi tiết các bước vận hành

### Ingestion

`python_crawl/main.py` chịu trách nhiệm:

- Lấy danh sách channel hoặc playlist từ config
- Gọi YouTube API
- Thu thập:
  - video metadata
  - statistics
  - comments
- Lưu dữ liệu theo ngày vào:
data/raw

---

### Staging

Scripts staging thực hiện:

- Chuẩn hóa tên cột
- Chuẩn hóa kiểu dữ liệu
- Chuẩn hóa timestamp
- Loại bỏ bản ghi trùng lặp

---

### Transformation

`dbt` thực hiện:

**Tạo các model**

- staging
- intermediate
- marts

**Áp dụng business logic**

- engagement rate
- growth rate
- rolling averages

**Chạy test để đảm bảo data quality**

---

### Serving

Kết quả pipeline có thể:

- Xuất ra CSV cho BI tools
- Hoặc push vào data warehouse để phục vụ dashboard

---

## dbt Models và Testing

### Models

**models/staging**

Chuẩn hóa dữ liệu raw.

**models/core**

Bảng chuẩn phục vụ phân tích:

- artists
- videos
- metrics

**models/marts**

Bảng phục vụ báo cáo KPI.

---

### Testing

Các loại test được sử dụng:

**Unit tests**

- Kiểm thử transform logic

**Data tests**

- not null
- uniqueness
- referential integrity

---

## Docker và triển khai

`docker-compose.yml` định nghĩa các service:

- crawler
- dbt runner
- database (optional)

Thư mục:
docker/init

chứa script khởi tạo environment.

Để deploy lên cloud:

- đổi `dbt profile` sang:

  - BigQuery
  - Redshift
  - Snowflake

- sử dụng CI pipeline để chạy dbt jobs.

---

## Logging và Monitoring

Logs được lưu trong:
logs/


Best practices:

- Ghi log mức `INFO` cho production
- Thêm `trace id` cho mỗi run
- Thiết lập alert khi pipeline thất bại

---

## Kiểm thử và chất lượng dữ liệu

Pipeline sử dụng nhiều lớp kiểm thử:

### Unit Tests

Kiểm thử các hàm xử lý trong `python_crawl`.

### Integration Tests

Chạy pipeline end-to-end với dataset mẫu.

### Data Quality Checks

Sử dụng `dbt tests`:

- uniqueness
- not null
- accepted ranges

### Regression Tests

So sánh các metrics giữa các run để phát hiện data drift.

---

## Troubleshooting Common Issues

### Không lấy được dữ liệu từ YouTube

- Kiểm tra `YOUTUBE_API_KEY`
- Kiểm tra quota API
- Kiểm tra network hoặc proxy

---

### dbt run lỗi kết nối

- Kiểm tra `profiles.yml`
- Kiểm tra credentials
- Kiểm tra dbt adapter

---

### Docker container crash

Kiểm tra logs container:

```bash
docker logs <container>
