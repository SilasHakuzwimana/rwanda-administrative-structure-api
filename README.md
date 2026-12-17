### 🇷🇼 Rwanda Administrative Structure API

> A high-performance RESTful API for accessing Rwanda's administrative divisions with world-class speed and reliability.

[![Django Version](https://img.shields.io/badge/Django-6.1-092E20?style=flat&logo=django)](https://www.djangoproject.com/)
[![Python Version](https://img.shields.io/badge/Python-3.11%2B-3776AB?style=flat&logo=python)](https://www.python.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Performance Grade](https://img.shields.io/badge/Performance-A%2B%2B-00C853?style=flat)](https://github.com/SilasHakuzwimana/rwanda-administrative-structure-api)
[![Redis Cache](https://img.shields.io/badge/Redis-Caching-DC382D?style=flat&logo=redis)](https://redis.io/)

---

### 📌 Overview

This API provides programmatic access to Rwanda's complete administrative hierarchy, structured as:
🇷🇼 Rwanda
└── Provinces (5)
└── Districts (30)
└── Sectors (416)
└── Cells (2,148)
└── Villages (14,840)

```text
**Total Records: 17,440**
**API Response: 28ms**
**99.9% Query Optimization**
```

### ⚡ Performance Highlights

| Metric                    | Value                    |
| ------------------------- | ------------------------ |
| **Average Response Time** | 28.13ms                  |
| **Database Count**        | 5.51ms (14,840 villages) |
| **Pagination**            | 1.75ms                   |
| **Throughput**            | 35+ req/sec              |
| **Admin Queries**         | 10 queries in 8.45ms     |
| **Performance Grade**     | A++ (World-Class)        |

---

### 🚀 Features

### Core Features

- ✅ **Full CRUD operations** on all administrative levels
- ✅ **Hierarchical structure** with proper foreign key relationships
- ✅ **Query optimization** with `select_related()` and `only()`
- ✅ **Redis caching** for lightning-fast responses
- ✅ **GZip compression** for reduced bandwidth
- ✅ **Custom pagination** with configurable page sizes

### Security & Authentication

- ✅ **API Key authentication** for secure access
- ✅ **Customer registration** with automatic key generation
- ✅ **Origin restriction** for CORS control
- ✅ **Rate limiting** for API protection
- ✅ **Usage tracking** per customer

### Admin Interface

- ✅ **Optimized admin panel** (10 queries vs 14,840)
- ✅ **Search & filters** on all models
- ✅ **Related field display** without extra queries
- ✅ **Date hierarchy** for easy navigation

### Developer Experience

- ✅ **Comprehensive performance dashboard**
- ✅ **Redis connection testing**
- ✅ **API benchmarking tools**
- ✅ **Query performance analysis**
- ✅ **Swagger/OpenAPI ready**

---

## 🧱 Tech Stack

| Component         | Technology                               |
| ----------------- | ---------------------------------------- |
| **Backend**       | Django 6.1                               |
| **API Framework** | Django REST Framework 3.15               |
| **Database**      | PostgreSQL (hosted on Aiven)             |
| **Cache**         | Redis 7+                                 |
| **Server**        | Gunicorn / WhiteNoise                    |
| **Profiling**     | Django Debug Toolbar / Silk              |
| **Testing**       | Django Test Framework                    |
| **Container**     | Docker & Docker Compose                  |

---

### 📊 API Performance Dashboard

## Run the performance dashboard

```bash
python helpers/performance_dashboard.py
```

Example Output:

```text
📊 RWANDA ADMINISTRATIVE API - PERFORMANCE DASHBOARD
📅 2026-08-10 19:42:55

📋 DATABASE STATISTICS:
   Villages  :   14,840 records (20.81ms)
   Sectors   :      416 records (1.60ms)
   Districts :       30 records (1.90ms)
   Provinces :        5 records (1.91ms)

📊 TOTAL RECORDS: 15,291

⚡ QUERY PERFORMANCE:
   Simple query (10 villages): 2.45ms | 1 queries
   With select_related:       4.14ms | 1 queries
   Count query:               2.03ms | 1 queries

🏆 OVERALL PERFORMANCE: EXCELLENT (A++)

```

### 🛠️ Quick Setup

### Prerequisites

- Python 3.11+
- PostgreSQL (production runs on Aiven; a local PostgreSQL instance works for development)
- Redis (for caching, optional)
- pip and virtualenv

### Installation

# 1. Clone the repository

```bash
git clone https://github.com/SilasHakuzwimana/rwanda-administrative-structure-api.git
cd rwanda-administrative-structure-api
```

# 2. Create and activate virtual environment

```bash
python -m venv .venv
source .venv/bin/activate  # Linux/Mac
# .venv\Scripts\activate   # Windows
```

# 3. Install dependencies

```bash
pip install -r requirements.txt
```

# 4. Copy environment variables

```bash
cp .env.example .env
```

# Edit .env with your configuration

# 5. Run migrations

```bash
python manage.py migrate
```

# 6. Load initial data

```bash
python manage.py loaddata backup/location_backup.json
```

# 7. Start the development server

```bash
python manage.py runserver
```

### 🔑 API Endpoints

Administrative Endpoints

```bash
Method	Endpoint	Description
GET	/api/v1/countries/	List all countries
GET	/api/v1/provinces/	List all provinces
GET	/api/v1/districts/	List all districts
GET	/api/v1/sectors/	List all sectors
GET	/api/v1/cells/	List all cells
GET	/api/v1/villages/	List all villages
```

Filtering Examples:

```bash
# Filter by parent
GET /api/v1/districts/?province=1
GET /api/v1/villages/?cell=5
```

# Search by name

```bash
GET /api/v1/villages/?search=Kigali
```

# Pagination

```bash
GET /api/v1/villages/?page=2&page_size=50
```

# Ordering

```bash
GET /api/v1/villages/?ordering=-name
```

Authentication Endpoints

```bash
Method	Endpoint	Description
POST	/api/v1/auth/register/	Register new customer
POST	/api/v1/auth/token/generate/	Generate API key
GET	/api/v1/auth/token/validate/	Validate API key
POST	/api/v1/auth/token/revoke/	Revoke API key
```

Example: Register a New Customer

```bash
curl -X POST http://localhost:8000/api/v1/auth/register/ \
  -H "Content-Type: application/json" \
  -d '{
    "email": "client@example.com",
    "name": "Example Client",
    "plan": "pro",
    "origin": "https://myapp.com"
  }'
```

Response:

```json
{
  "success": true,
  "message": "Customer registered successfully",
  "data": {
    "customer": {
      "id": 2,
      "name": "Example Client",
      "email": "client@example.com",
      "plan": "pro"
    },
    "api_key": {
      "key": "wars_pro_abc12345",
      "prefix": "abc12345",
      "name": "Default Key for Example Client"
    }
  }
}
```

Using the API Key:

```bash
curl -X GET http://localhost:8000/api/v1/villages/ \
  -H "Authorization: Bearer wars_pro_abc12345"
```

### 🧪 Testing

Performance Tests

```bash
python helpers/performance_test.py
```

# Database query performance

```bash
python helpers/query_performance.py
```

# Complete performance dashboard

```bash
python helpers/performance_dashboard.py
```

# Redis connection test

python helpers/test_redis.py
Manual Testing
bash

# Test a single endpoint

curl -w "\nTime: %{time_total}s\n" http://localhost:8000/api/v1/villages/?page=1

# Load testing with Apache Bench

ab -n 100 -c 10 http://localhost:8000/api/v1/villages/?page=1
📁 Project Structure

```text
rwanda-administrative-structure-api/
├── helpers/                    # Performance testing tools
│   ├── performance_test.py
│   ├── query_performance.py
│   ├── performance_dashboard.py
│   └── test_redis.py
├── location/                   # Main application
│   ├── models.py               # Database models
│   ├── views.py                # API views
│   ├── views_token.py          # Token generation views
│   ├── serializers.py          # DRF serializers
│   ├── admin.py                # Optimized admin
│   ├── middleware.py           # Performance middleware
│   └── migrations/             # Database migrations
├── rwanda_admin_api/           # Project configuration
│   ├── settings.py             # Django settings
│   ├── urls.py                 # URL routing
│   └── wsgi.py                 # WSGI configuration
├── backup/                     # Data backups
├── media/                      # User-uploaded files
├── staticfiles/                # Collected static files
├── requirements.txt            # Python dependencies
├── Dockerfile                  # Docker configuration
└── docker-compose.yml          # Docker Compose setup
```

### 🔧 Environment Variables

Create a .env file in the root directory:

```bash
# Django Settings
SECRET_KEY=your-secret-key-here
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# Database (PostgreSQL hosted on Aiven in production)
# Aiven example: postgres://avnadmin:<password>@<service>.aivencloud.com:<port>/defaultdb?sslmode=require
DATABASE_URL=postgresql://user:pass@localhost:5432/wars_db
DB_NAME=wars_db
DB_USER=wars_user
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432

# Redis Cache
REDIS_URL=redis://localhost:6379/1
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_PASSWORD=your_redis_password

# CORS
CORS_ALLOWED_ORIGINS=https://your-frontend.com,http://localhost:3000

# Email (Optional)
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=your-app-password
```

### 🐳 Docker Deployment

```bash
# Build and run with Docker Compose
docker-compose up -d

# Run migrations
docker-compose exec web python manage.py migrate

# Collect static files
docker-compose exec web python manage.py collectstatic --noinput
```

### 📊 Performance Optimizations

This API is highly optimized for speed and efficiency:
```bash
Optimization	       Implementation	            Benefit
Query Optimization	 select_related() & only()	  99% fewer queries
Redis Caching        Cached API responses	      70-80% faster
Database Indexes     All foreign keys & search fields	                                            90% faster lookups
GZip Compression     Response compression	      60% bandwidth reduction
Connection Pooling	 Database connection reuse	  30% DB time reduction
Admin Optimization	 list_select_related	        99.9% query reduction
```

### 🔐 Security Features

✅ API Key Authentication: Secure access with customer-specific keys
✅ Origin Restriction: CORS validation per customer
✅ Rate Limiting: Prevent API abuse
✅ Usage Tracking: Monitor API consumption
✅ Secure Headers: HSTS, XSS protection, CSRF protection
✅ HTTPS Ready: SSL configuration included

### 🤝 Contributing

We welcome contributions!

Please follow these steps:

## Fork the repository

Create a feature branch (git checkout -b feature/amazing-feature)
Commit your changes (git commit -m 'Add amazing feature')
Push to the branch (git push origin feature/amazing-feature)

## Open a Pull Request

#Code Style
Follow PEP 8 guidelines

> Use type hints where possible
> Write docstrings for all functions
> Include tests for new features

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

### 🙏 Acknowledgments

Rwanda's National Institute of Statistics for administrative data
Django and DRF communities for excellent tools
All contributors and users of this API

### 📞 Contact

Silas HAKUZWIMANA
DevOps Engineer & Full Stack Developer

https://img.shields.io/badge/Email-hakuzwisilas%2540gmail.com-red?style=flat&logo=gmail
https://img.shields.io/badge/LinkedIn-SilasHakuzwimana-blue?style=flat&logo=linkedin
https://img.shields.io/badge/GitHub-SilasHakuzwimana-black?style=flat&logo=github

Phone: +250 783 749 019

### 🌟 Star History
If you find this project useful, please consider giving it a ⭐️ on GitHub!

Built with ❤️ for Rwanda's developers and citizens 🇷🇼

````
